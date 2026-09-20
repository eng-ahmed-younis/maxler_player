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
import 'package:maxler_player/features/home/domain/usecase/get_media_counts_use_case.dart';
import 'package:maxler_player/features/home/domain/usecase/get_recent_media_use_case.dart';
import 'package:maxler_player/features/home/domain/usecase/get_video_files_use_case.dart';
import 'package:maxler_player/features/home/domain/usecase/search_media_use_case.dart';

part 'home_event.dart';
part 'home_state.dart';

@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetMediaCountsUseCase _getMediaCountsUseCase;
  final GetAudioTracksUseCase _getAudioTracksUseCase;
  final GetVideoFilesUseCase _getVideoFilesUseCase;
  final GetRecentMediaUseCase _getRecentMediaUseCase;
  final SearchMediaUseCase _searchMediaUseCase;
  final AudioPlayerService _audioPlayerService;

  StreamSubscription<PlayerState>? _playerStateSubscription;

  HomeBloc(
    this._getMediaCountsUseCase,
    this._getAudioTracksUseCase,
    this._getVideoFilesUseCase,
    this._getRecentMediaUseCase,
    this._searchMediaUseCase,
    this._audioPlayerService,
  ) : super(const HomeState()) {
    on<LoadHomeMediaEvent>(_onLoadHomeMedia);
    on<ScanDeviceStorageEvent>(_onScanDeviceStorage);
    on<SearchHomeMediaEvent>(_onSearchMedia);
    on<PlayTrackEvent>(_onPlayTrack);
    on<TogglePlayPauseEvent>(_onTogglePlayPause);
    on<AudioPlaybackStateChangedEvent>(_onAudioPlaybackStateChanged);
    on<ToggleHomeDisplayModeEvent>(_onToggleDisplayMode);

    _listenToPlayerState();
  }

  void _listenToPlayerState() {
    _playerStateSubscription =
        _audioPlayerService.playerStateStream.listen((playerState) {
      add(AudioPlaybackStateChangedEvent(isPlaying: playerState.playing));
    });
  }

  @override
  Future<void> close() {
    _playerStateSubscription?.cancel();
    return super.close();
  }

  Future<void> _onLoadHomeMedia(
    LoadHomeMediaEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(status: HomeStatus.loading));

    try {
      final counts = await _getMediaCountsUseCase.execute();
      final recentMedia = await _getRecentMediaUseCase.execute();
      final audioTracks = await _getAudioTracksUseCase.execute();
      final videoFiles = await _getVideoFilesUseCase.execute();

      final totalMediaCount = counts.audioCount + counts.videoCount;
      final isFirstRunEmpty = totalMediaCount == 0;

      emit(state.copyWith(
        status: HomeStatus.success,
        isFirstRunEmpty: isFirstRunEmpty,
        audioCount: counts.audioCount,
        videoCount: counts.videoCount,
        recentAudios: recentMedia.recentAudios,
        recentVideos: recentMedia.recentVideos,
        audioTracks: audioTracks,
        videoFiles: videoFiles,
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

    try {
      final audioTracks = await _getAudioTracksUseCase.execute();
      final videoFiles = await _getVideoFilesUseCase.execute();
      final recentMedia = await _getRecentMediaUseCase.execute();

      final hasMedia = audioTracks.isNotEmpty || videoFiles.isNotEmpty;

      emit(state.copyWith(
        status: HomeStatus.success,
        isFirstRunEmpty: !hasMedia,
        audioCount: audioTracks.length,
        videoCount: videoFiles.length,
        audioTracks: audioTracks,
        videoFiles: videoFiles,
        recentAudios: recentMedia.recentAudios,
        recentVideos: recentMedia.recentVideos,
        activePlayingTrack: audioTracks.isNotEmpty ? audioTracks.first : null,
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
    await _audioPlayerService.playTrack(event.track);
    emit(state.copyWith(
      activePlayingTrack: event.track,
      isAudioPlaying: true,
      isFirstRunEmpty: false,
    ));
  }

  Future<void> _onTogglePlayPause(
    TogglePlayPauseEvent event,
    Emitter<HomeState> emit,
  ) async {
    await _audioPlayerService.togglePlayPause();
    emit(state.copyWith(
      isAudioPlaying: _audioPlayerService.isPlaying,
    ));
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
}
