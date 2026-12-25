import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:just_audio/just_audio.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_type.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_order.dart';
import 'package:maxler_player/core/service/audio/api/audio_player_service.dart';
import 'package:maxler_player/core/service/audio/impl/audio_player_handler.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';
import 'package:maxler_player/core/service/media/video_resume_store.dart';
import 'package:maxler_player/core/utils/app_side_effect.dart';
import 'package:maxler_player/core/utils/default_values.dart';
import 'package:maxler_player/core/database/usecase/record_play_use_case.dart';
import 'package:maxler_player/features/home/domain/usecase/get_audio_tracks_use_case.dart';
import 'package:maxler_player/features/home/domain/usecase/get_recent_media_use_case.dart';
import 'package:maxler_player/features/home/domain/usecase/get_video_files_use_case.dart';
import 'package:maxler_player/features/home/domain/usecase/search_media_use_case.dart';

part 'home_event.dart';
part 'home_state.dart';

@lazySingleton
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetAudioTracksUseCase _getAudioTracksUseCase;
  final GetVideoFilesUseCase _getVideoFilesUseCase;
  final SearchMediaUseCase _searchMediaUseCase;
  final AudioPlayerService _audioPlayerService;
  final RecordPlayUseCase _recordPlayUseCase;
  final GetRecentMediaUseCase _getRecentMediaUseCase;

  StreamSubscription<PlayerState>? _playerStateSubscription;
  StreamSubscription<LocalAudioTrack>? _trackSubscription;
  StreamSubscription<double>? _volumeSubscription;
  StreamSubscription<void>? _videoHistorySubscription;
  int _mediaLoadRevision = 0;
  PlayTrackEvent? _failedPlayback;
  int _playRequest = 0;
  bool _wasCompleted = false;

  void retryPlayback() {
    final event = _failedPlayback;
    if (event != null) add(event);
  }

  HomeBloc(
    this._getAudioTracksUseCase,
    this._getVideoFilesUseCase,
    this._searchMediaUseCase,
    this._audioPlayerService,
    this._recordPlayUseCase,
    this._getRecentMediaUseCase,
  ) : super(HomeState(volume: _audioPlayerService.volume)) {
    on<LoadHomeMediaEvent>(_onLoadHomeMedia);
    on<RefreshRecentMediaEvent>(_onRefreshRecentMedia);
    on<ScanDeviceStorageEvent>(_onScanDeviceStorage);
    on<SortAudioMediaEvent>(_onSortAudioMedia);
    on<SearchHomeMediaEvent>(_onSearchMedia);
    on<PlayTrackEvent>(_onPlayTrack);
    on<TogglePlayPauseEvent>(_onTogglePlayPause);
    on<AudioPlaybackStateChangedEvent>(_onAudioPlaybackStateChanged);
    on<ToggleHomeDisplayModeEvent>(_onToggleDisplayMode);
    on<PlayNextTrackEvent>(_onPlayNextTrack);
    on<PlayPreviousTrackEvent>(_onPlayPreviousTrack);
    on<SeekToTrackEvent>(_onSeekTo);
    on<SetVolumeEvent>(_onSetVolume);
    on<ToggleGridViewEvent>(_onToggleGridView);
    on<RenameVideoEvent>(_onRenameVideo);
    on<DeleteVideoEvent>(_onDeleteVideo);

    _listenToPlayerState();
    _trackSubscription = _audioPlayerService.trackStream.listen((_) {
      add(AudioPlaybackStateChangedEvent(isPlaying: _audioPlayerService.isPlaying));
    });
    _videoHistorySubscription = VideoResumeStore.changes.listen(
      (_) => add(const RefreshRecentMediaEvent()),
    );
    _setupNotificationCallbacks();
  }

  void _setupNotificationCallbacks() {
    try {
      if (serviceLocator.isRegistered<AudioPlayerHandler>()) {
        final handler = serviceLocator<AudioPlayerHandler>();
        handler.onSkipToNext = () async {
          add(const PlayNextTrackEvent());
        };
        handler.onSkipToPrevious = () async {
          add(const PlayPreviousTrackEvent());
        };
      }
    } catch (_) {}
  }

  void _listenToPlayerState() {
    _playerStateSubscription =
        _audioPlayerService.playerStateStream.listen((playerState) {
      final isPlaying = playerState.playing &&
          playerState.processingState != ProcessingState.completed;
      add(AudioPlaybackStateChangedEvent(isPlaying: isPlaying));
      final completed = playerState.processingState == ProcessingState.completed;
      if (completed && !_wasCompleted) {
        unawaited(_audioPlayerService.savePlaybackPosition());
      }
      if (completed && !_wasCompleted && _audioPlayerService.shouldAdvanceOnCompletion) {
        final queue = _audioPlayerService.queue;
        final index = queue.indexWhere((track) => track == _audioPlayerService.currentTrack);
        if (index >= 0 && index + 1 < queue.length) {
          add(PlayTrackEvent(track: queue[index + 1], queue: queue));
        }
      }
      _wasCompleted = completed;
    });
    _volumeSubscription =
        _audioPlayerService.volumeStream.listen((volume) {
      add(SetVolumeEvent(volume: volume));
    });
  }

  @override
  Future<void> close() {
    _playerStateSubscription?.cancel();
    _trackSubscription?.cancel();
    _volumeSubscription?.cancel();
    _videoHistorySubscription?.cancel();
    return super.close();
  }

  Future<void> _onLoadHomeMedia(
    LoadHomeMediaEvent event,
    Emitter<HomeState> emit,
  ) async {
    final revision = ++_mediaLoadRevision;
    emit(state.copyWith(status: HomeStatus.loading, isScanning: false));
    await Future.delayed(const Duration(milliseconds: 16));
    if (revision != _mediaLoadRevision) return;

    try {
      final results = await Future.wait([
        _getAudioTracksUseCase.execute(),
        _getVideoFilesUseCase.execute(),
        _getRecentMediaUseCase.execute(limit: 10),
        _getVideoFilesUseCase.count(),
      ]);
      if (revision != _mediaLoadRevision) return;

      final audioTracks = results[0] as List<LocalAudioTrack>;
      final videoFiles = results[1] as List<LocalVideoFile>;
      final recentMedia = results[2] as HomeRecentMediaResult;

      final audioCount = audioTracks.length;
      final videoCount = results[3] as int;
      final totalMediaCount = audioCount + videoCount;
      final isFirstRunEmpty = totalMediaCount == 0;

      emit(state.copyWith(
        status: HomeStatus.success,
        isFirstRunEmpty: isFirstRunEmpty,
        audioCount: audioCount,
        videoCount: videoCount,
        recentAudios: recentMedia.recentAudios,
        recentVideos: recentMedia.inProgressVideos,
        audioTracks: audioTracks,
        videoFiles: videoFiles,
        activePlayingTrack: state.activePlayingTrack ??
            (audioTracks.isNotEmpty ? audioTracks.first : DefaultValues.defaultQuranTrack),
      ));
    } catch (e) {
      if (revision != _mediaLoadRevision) return;
      emit(state.copyWith(
        status: HomeStatus.error,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onScanDeviceStorage(
    ScanDeviceStorageEvent event,
    Emitter<HomeState> emit,
  ) async {
    final revision = ++_mediaLoadRevision;
    emit(state.copyWith(status: HomeStatus.loading, isScanning: true));

    // Clear media cache to perform a fresh scan of device storage
    _getAudioTracksUseCase.clearCache();

    final stopwatch = Stopwatch()..start();

    try {
      final results = await Future.wait([
        _getAudioTracksUseCase.execute(),
        _getVideoFilesUseCase.execute(),
        _getRecentMediaUseCase.execute(limit: 10),
        _getVideoFilesUseCase.count(),
      ]);

      final elapsed = stopwatch.elapsedMilliseconds;
      if (elapsed < 800) {
        await Future.delayed(Duration(milliseconds: 800 - elapsed));
      }
      // An older load must not replace the results of a newer rescan.
      if (revision != _mediaLoadRevision) return;

      final audioTracks = results[0] as List<LocalAudioTrack>;
      final videoFiles = results[1] as List<LocalVideoFile>;
      final recentMedia = results[2] as HomeRecentMediaResult;

      final videoCount = results[3] as int;
      final hasMedia = audioTracks.isNotEmpty || videoCount > 0;

      emit(state.copyWith(
        status: HomeStatus.success,
        isScanning: false,
        isFirstRunEmpty: !hasMedia,
        audioCount: audioTracks.length,
        videoCount: videoCount,
        videoLibraryRevision: state.videoLibraryRevision + 1,
        audioTracks: audioTracks,
        videoFiles: videoFiles,
        recentAudios: recentMedia.recentAudios,
        recentVideos: recentMedia.inProgressVideos,
        activePlayingTrack: state.activePlayingTrack ??
            (audioTracks.isNotEmpty ? audioTracks.first : DefaultValues.defaultQuranTrack),
        effect: AppSideEffect.showMessage,
        effectId: DateTime.now().millisecondsSinceEpoch,
      ));
    } catch (e) {
      if (revision != _mediaLoadRevision) return;
      emit(state.copyWith(
        status: HomeStatus.error,
        isScanning: false,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onSortAudioMedia(
    SortAudioMediaEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(status: HomeStatus.loading));
    try {
      final sortedAudioTracks = await _getAudioTracksUseCase.execute(
        sortType: event.sortType,
        sortOrder: event.sortOrder,
      );

      emit(state.copyWith(
        status: HomeStatus.success,
        currentSortType: event.sortType,
        currentSortOrder: event.sortOrder,
        audioTracks: sortedAudioTracks,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: HomeStatus.error,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onSearchMedia(
    SearchHomeMediaEvent event,
    Emitter<HomeState> emit,
  ) async {
    final searchResults = await _searchMediaUseCase.execute(event.query);
    emit(state.copyWith(
      searchQuery: event.query,
      audioTracks: searchResults.audioTracks,
      videoFiles: searchResults.videoFiles,
    ));
  }

  Future<void> _onPlayTrack(
    PlayTrackEvent event,
    Emitter<HomeState> emit,
  ) async {
    final request = ++_playRequest;
    final queue = event.queue ?? state.audioTracks;
    try {
      if (event.initialPosition == null) {
        await _audioPlayerService.playTrack(event.track, queue: queue);
      } else {
        await _audioPlayerService.playTrack(
          event.track,
          queue: queue,
          initialPosition: event.initialPosition,
        );
      }
    } catch (_) {
      if (request != _playRequest) return;
      _failedPlayback = PlayTrackEvent(
        track: event.track,
        queue: queue,
        initialPosition: event.initialPosition,
      );
      emit(state.copyWith(
        isAudioPlaying: _audioPlayerService.isPlaying,
        effect: AppSideEffect.showError,
        effectId: state.effectId + 1,
      ));
      return;
    }
    if (request != _playRequest) return;
    _failedPlayback = null;
    emit(state.copyWith(
      activePlayingTrack: event.track,
      isAudioPlaying: _audioPlayerService.isPlaying,
      isFirstRunEmpty: false,
    ));
    try {
      await _recordPlayUseCase.execute(songId: event.track.id.toString());
      if (request == _playRequest) {
        add(const RefreshRecentMediaEvent());
      }
    } catch (_) {}
  }

  Future<void> _onRefreshRecentMedia(
    RefreshRecentMediaEvent event,
    Emitter<HomeState> emit,
  ) async {
    try {
      final recent = await _getRecentMediaUseCase.execute(limit: 10);
      emit(state.copyWith(
        recentAudios: recent.recentAudios,
        recentVideos: recent.inProgressVideos,
      ));
    } catch (_) {}
  }

  Future<void> _onTogglePlayPause(
    TogglePlayPauseEvent event,
    Emitter<HomeState> emit,
  ) async {
    final activeTrack = state.activePlayingTrack ?? DefaultValues.defaultQuranTrack;
    if (_audioPlayerService.currentTrack == null) {
      add(PlayTrackEvent(track: activeTrack));
    } else {
      try {
        await _audioPlayerService.togglePlayPause();
      } catch (_) {
        _failedPlayback = PlayTrackEvent(
          track: activeTrack,
          queue: _audioPlayerService.queue,
        );
        emit(state.copyWith(
          effect: AppSideEffect.showError,
          effectId: state.effectId + 1,
        ));
      }
    }
  }

  void _onAudioPlaybackStateChanged(
    AudioPlaybackStateChangedEvent event,
    Emitter<HomeState> emit,
  ) {
    emit(state.copyWith(
      activePlayingTrack: _audioPlayerService.currentTrack,
      isAudioPlaying: event.isPlaying,
    ));
  }

  void _onToggleDisplayMode(
    ToggleHomeDisplayModeEvent event,
    Emitter<HomeState> emit,
  ) {
    emit(state.copyWith(
      isFirstRunEmpty: !state.isFirstRunEmpty,
    ));
  }

  void _onToggleGridView(
    ToggleGridViewEvent event,
    Emitter<HomeState> emit,
  ) {
    emit(state.copyWith(isGridView: !state.isGridView));
  }

  void _onPlayNextTrack(PlayNextTrackEvent event, Emitter<HomeState> emit) =>
      _skipTrack(1);

  void _onPlayPreviousTrack(PlayPreviousTrackEvent event, Emitter<HomeState> emit) =>
      _skipTrack(-1);

  void _skipTrack(int direction) {
    final queue = _audioPlayerService.queue;
    if (queue.isEmpty) return;
    final current = _audioPlayerService.currentTrack;
    final index = queue.indexWhere((track) => track == current);
    final next = (index + direction + queue.length) % queue.length;
    final candidates = queue.where((track) => track != current).toList();
    final track = direction > 0 &&
            _audioPlayerService.isShuffleModeEnabled &&
            candidates.isNotEmpty
        ? (candidates..shuffle()).first
        : queue[next];
    add(PlayTrackEvent(track: track, queue: queue));
  }

  Future<void> _onSeekTo(
    SeekToTrackEvent event,
    Emitter<HomeState> emit,
  ) async {
    await _audioPlayerService.seek(event.position);
  }

  Future<void> _onSetVolume(
    SetVolumeEvent event,
    Emitter<HomeState> emit,
  ) async {
    final clamped = event.volume.clamp(0.0, 1.0);
    emit(state.copyWith(volume: clamped));
    if ((_audioPlayerService.volume - clamped).abs() > 0.001) {
      await _audioPlayerService.setVolume(clamped);
    }
  }

  Future<void> _onRenameVideo(
    RenameVideoEvent event,
    Emitter<HomeState> emit,
  ) async {
    try {
      final updatedVideo = await _getVideoFilesUseCase.renameVideo(
        video: event.video,
        newName: event.newName,
      );

      final updatedVideos = state.videoFiles.map((v) {
        if (v.id == event.video.id || v.path == event.video.path) {
          return updatedVideo;
        }
        return v;
      }).where((v) {
        if (!v.path.startsWith('http://') && !v.path.startsWith('https://')) {
          return File(v.path).existsSync();
        }
        return true;
      }).toList();

      final updatedRecentVideos = state.recentVideos.map((v) {
        if (v.id == event.video.id || v.path == event.video.path) {
          return updatedVideo;
        }
        return v;
      }).where((v) {
        if (!v.path.startsWith('http://') && !v.path.startsWith('https://')) {
          return File(v.path).existsSync();
        }
        return true;
      }).toList();

      emit(state.copyWith(
        status: HomeStatus.success,
        videoFiles: updatedVideos,
        videoLibraryRevision: state.videoLibraryRevision + 1,
        recentVideos: updatedRecentVideos,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: HomeStatus.error,
        errorMessage: 'Failed to rename video: $e',
        effect: AppSideEffect.mediaFileError,
        effectId: state.effectId + 1,
      ));
    }
  }

  Future<void> _onDeleteVideo(
    DeleteVideoEvent event,
    Emitter<HomeState> emit,
  ) async {
    try {
      await _getVideoFilesUseCase.deleteVideo(video: event.video);

      final updatedVideos = state.videoFiles
          .where((v) => v.id != event.video.id && v.path != event.video.path)
          .toList();

      final updatedRecentVideos = state.recentVideos
          .where((v) => v.id != event.video.id && v.path != event.video.path)
          .toList();

      final newCount = (state.videoCount - 1).clamp(0, 999999);

      emit(state.copyWith(
        status: HomeStatus.success,
        videoFiles: updatedVideos,
        videoLibraryRevision: state.videoLibraryRevision + 1,
        recentVideos: updatedRecentVideos,
        videoCount: newCount,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: HomeStatus.error,
        errorMessage: 'Failed to delete video: $e',
        effect: AppSideEffect.mediaFileError,
        effectId: state.effectId + 1,
      ));
    }
  }
}
