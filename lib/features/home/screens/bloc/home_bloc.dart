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
  StreamSubscription<double>? _volumeSubscription;

  HomeBloc(
    this._getAudioTracksUseCase,
    this._getVideoFilesUseCase,
    this._searchMediaUseCase,
    this._audioPlayerService,
    this._recordPlayUseCase,
    this._getRecentMediaUseCase,
  ) : super(HomeState(volume: _audioPlayerService.volume)) {
    on<LoadHomeMediaEvent>(_onLoadHomeMedia);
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
    });
    _volumeSubscription =
        _audioPlayerService.volumeStream.listen((volume) {
      add(SetVolumeEvent(volume: volume));
    });
  }

  @override
  Future<void> close() {
    _playerStateSubscription?.cancel();
    _volumeSubscription?.cancel();
    return super.close();
  }

  Future<void> _onLoadHomeMedia(
    LoadHomeMediaEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(status: HomeStatus.loading));
    await Future.delayed(const Duration(milliseconds: 16));

    try {
      final results = await Future.wait([
        _getAudioTracksUseCase.execute(),
        _getVideoFilesUseCase.execute(),
        _getRecentMediaUseCase.execute(limit: 10),
      ]);

      final audioTracks = results[0] as List<LocalAudioTrack>;
      final videoFiles = results[1] as List<LocalVideoFile>;
      final recentMedia = results[2] as HomeRecentMediaResult;

      final audioCount = audioTracks.length;
      final videoCount = videoFiles.length;
      final totalMediaCount = audioCount + videoCount;
      final isFirstRunEmpty = totalMediaCount == 0;

      emit(state.copyWith(
        status: HomeStatus.success,
        isFirstRunEmpty: isFirstRunEmpty,
        audioCount: audioCount,
        videoCount: videoCount,
        recentAudios: recentMedia.recentAudios,
        recentVideos: recentMedia.recentVideos,
        audioTracks: audioTracks,
        videoFiles: videoFiles,
        activePlayingTrack: state.activePlayingTrack ??
            (audioTracks.isNotEmpty ? audioTracks.first : DefaultValues.defaultQuranTrack),
      ));
    } catch (e) {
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
    emit(state.copyWith(status: HomeStatus.loading, isScanning: true));

    // Clear media cache to perform a fresh scan of device storage
    _getAudioTracksUseCase.clearCache();

    final stopwatch = Stopwatch()..start();

    try {
      final results = await Future.wait([
        _getAudioTracksUseCase.execute(),
        _getVideoFilesUseCase.execute(),
        _getRecentMediaUseCase.execute(limit: 10),
      ]);

      final elapsed = stopwatch.elapsedMilliseconds;
      if (elapsed < 800) {
        await Future.delayed(Duration(milliseconds: 800 - elapsed));
      }

      final audioTracks = results[0] as List<LocalAudioTrack>;
      final videoFiles = results[1] as List<LocalVideoFile>;
      final recentMedia = results[2] as HomeRecentMediaResult;

      final hasMedia = audioTracks.isNotEmpty || videoFiles.isNotEmpty;

      emit(state.copyWith(
        status: HomeStatus.success,
        isScanning: false,
        isFirstRunEmpty: !hasMedia,
        audioCount: audioTracks.length,
        videoCount: videoFiles.length,
        audioTracks: audioTracks,
        videoFiles: videoFiles,
        recentAudios: recentMedia.recentAudios,
        recentVideos: recentMedia.recentVideos,
        activePlayingTrack: state.activePlayingTrack ??
            (audioTracks.isNotEmpty ? audioTracks.first : DefaultValues.defaultQuranTrack),
        effect: AppSideEffect.showMessage,
        effectId: DateTime.now().millisecondsSinceEpoch,
      ));
    } catch (e) {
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
    emit(state.copyWith(
      activePlayingTrack: event.track,
      isAudioPlaying: true,
      isFirstRunEmpty: false,
    ));
    await _audioPlayerService.playTrack(event.track);
    try {
      await _recordPlayUseCase.execute(songId: event.track.id.toString());
      // Refresh recent media after recording a new play
      add(const LoadHomeMediaEvent());
    } catch (_) {}
  }

  Future<void> _onTogglePlayPause(
    TogglePlayPauseEvent event,
    Emitter<HomeState> emit,
  ) async {
    final activeTrack = state.activePlayingTrack ?? DefaultValues.defaultQuranTrack;
    if (_audioPlayerService.currentTrack == null) {
      emit(state.copyWith(activePlayingTrack: activeTrack, isAudioPlaying: true));
      await _audioPlayerService.playTrack(activeTrack);
    } else {
      final nextIsPlaying = !state.isAudioPlaying;
      emit(state.copyWith(isAudioPlaying: nextIsPlaying));
      await _audioPlayerService.togglePlayPause();
    }
  }

  void _onAudioPlaybackStateChanged(
    AudioPlaybackStateChangedEvent event,
    Emitter<HomeState> emit,
  ) {
    emit(state.copyWith(isAudioPlaying: event.isPlaying));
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

  Future<void> _onPlayNextTrack(
    PlayNextTrackEvent event,
    Emitter<HomeState> emit,
  ) async {
    if (state.audioTracks.isEmpty) return;
    final currentTrack = state.activePlayingTrack;
    int currentIndex =
        state.audioTracks.indexWhere((t) => t.id == currentTrack?.id);
    if (currentIndex == -1) {
      currentIndex = 0;
    }
    final nextIndex = (currentIndex + 1) % state.audioTracks.length;
    final nextTrack = state.audioTracks[nextIndex];
    add(PlayTrackEvent(track: nextTrack));
  }

  Future<void> _onPlayPreviousTrack(
    PlayPreviousTrackEvent event,
    Emitter<HomeState> emit,
  ) async {
    if (state.audioTracks.isEmpty) return;
    final currentTrack = state.activePlayingTrack;
    int currentIndex =
        state.audioTracks.indexWhere((t) => t.id == currentTrack?.id);
    if (currentIndex == -1) {
      currentIndex = 0;
    }
    final prevIndex =
        (currentIndex - 1 + state.audioTracks.length) % state.audioTracks.length;
    final prevTrack = state.audioTracks[prevIndex];
    add(PlayTrackEvent(track: prevTrack));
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
        recentVideos: updatedRecentVideos,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: HomeStatus.error,
        errorMessage: 'Failed to rename video: $e',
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
        recentVideos: updatedRecentVideos,
        videoCount: newCount,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: HomeStatus.error,
        errorMessage: 'Failed to delete video: $e',
      ));
    }
  }
}
