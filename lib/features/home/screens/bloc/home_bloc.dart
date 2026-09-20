import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:just_audio/just_audio.dart';
import 'package:maxler_player/core/service/audio/api/audio_player_service.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';
import 'package:maxler_player/core/utils/app_side_effect.dart';
import 'package:maxler_player/core/utils/default_values.dart';
import 'package:maxler_player/features/home/domain/usecase/get_audio_tracks_use_case.dart';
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

  StreamSubscription<PlayerState>? _playerStateSubscription;
  StreamSubscription<double>? _volumeSubscription;

  HomeBloc(
    this._getAudioTracksUseCase,
    this._getVideoFilesUseCase,
    this._searchMediaUseCase,
    this._audioPlayerService,
  ) : super(HomeState(volume: _audioPlayerService.volume)) {
    on<LoadHomeMediaEvent>(_onLoadHomeMedia);
    on<ScanDeviceStorageEvent>(_onScanDeviceStorage);
    on<SearchHomeMediaEvent>(_onSearchMedia);
    on<PlayTrackEvent>(_onPlayTrack);
    on<TogglePlayPauseEvent>(_onTogglePlayPause);
    on<AudioPlaybackStateChangedEvent>(_onAudioPlaybackStateChanged);
    on<ToggleHomeDisplayModeEvent>(_onToggleDisplayMode);
    on<PlayNextTrackEvent>(_onPlayNextTrack);
    on<PlayPreviousTrackEvent>(_onPlayPreviousTrack);
    on<SeekToTrackEvent>(_onSeekTo);
    on<SetVolumeEvent>(_onSetVolume);

    _listenToPlayerState();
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
      ]);

      final audioTracks = results[0] as List<LocalAudioTrack>;
      final videoFiles = results[1] as List<LocalVideoFile>;

      final audioCount = audioTracks.length;
      final videoCount = videoFiles.length;
      final totalMediaCount = audioCount + videoCount;
      final isFirstRunEmpty = totalMediaCount == 0;

      emit(state.copyWith(
        status: HomeStatus.success,
        isFirstRunEmpty: isFirstRunEmpty,
        audioCount: audioCount,
        videoCount: videoCount,
        recentAudios: audioTracks.take(10).toList(),
        recentVideos: videoFiles.take(10).toList(),
        audioTracks: audioTracks,
        videoFiles: videoFiles,
        activePlayingTrack: state.activePlayingTrack ??
            (audioTracks.isNotEmpty ? audioTracks.first : null),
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
    emit(state.copyWith(status: HomeStatus.loading));
    await Future.delayed(const Duration(milliseconds: 16));

    try {
      final results = await Future.wait([
        _getAudioTracksUseCase.execute(),
        _getVideoFilesUseCase.execute(),
      ]);

      final audioTracks = results[0] as List<LocalAudioTrack>;
      final videoFiles = results[1] as List<LocalVideoFile>;

      final hasMedia = audioTracks.isNotEmpty || videoFiles.isNotEmpty;

      emit(state.copyWith(
        status: HomeStatus.success,
        isFirstRunEmpty: !hasMedia,
        audioCount: audioTracks.length,
        videoCount: videoFiles.length,
        audioTracks: audioTracks,
        videoFiles: videoFiles,
        recentAudios: audioTracks.take(10).toList(),
        recentVideos: videoFiles.take(10).toList(),
        activePlayingTrack: state.activePlayingTrack ??
            (audioTracks.isNotEmpty ? audioTracks.first : null),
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
  }

  Future<void> _onTogglePlayPause(
    TogglePlayPauseEvent event,
    Emitter<HomeState> emit,
  ) async {
    final nextIsPlaying = !state.isAudioPlaying;
    emit(state.copyWith(isAudioPlaying: nextIsPlaying));
    await _audioPlayerService.togglePlayPause();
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
}
