import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:just_audio/just_audio.dart';
import 'package:maxler_player/core/database/usecase/record_play_use_case.dart';
import 'package:maxler_player/core/service/audio/api/audio_player_service.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/features/home/domain/usecase/get_audio_tracks_use_case.dart';
import 'package:maxler_player/features/music/bloc/music_event.dart';
import 'package:maxler_player/features/music/bloc/music_state.dart';

@injectable
class MusicBloc extends Bloc<MusicEvent, MusicState> {
  final GetAudioTracksUseCase _getAudioTracksUseCase;
  final AudioPlayerService _audioPlayerService;
  final RecordPlayUseCase _recordPlayUseCase;

  StreamSubscription<PlayerState>? _playerStateSubscription;
  StreamSubscription<double>? _volumeSubscription;

  MusicBloc(
    this._getAudioTracksUseCase,
    this._audioPlayerService,
    this._recordPlayUseCase,
  ) : super(MusicState(volume: _audioPlayerService.volume)) {
    on<LoadMusicEvent>(_onLoadMusic);
    on<FilterMusicEvent>(_onFilterMusic);
    on<SearchMusicEvent>(_onSearchMusic);
    on<SortAudioMediaEvent>(_onSortAudioMedia);
    on<ToggleGridViewEvent>(_onToggleGridView);
    on<PlayTrackEvent>(_onPlayTrack);
    on<TogglePlayPauseEvent>(_onTogglePlayPause);
    on<AudioPlaybackStateChangedEvent>(_onAudioPlaybackStateChanged);
    on<SetVolumeEvent>(_onSetVolume);

    _listenToPlayerState();
  }

  void _listenToPlayerState() {
    _playerStateSubscription = _audioPlayerService.playerStateStream.listen((
      playerState,
    ) {
      final isPlaying =
          playerState.playing &&
          playerState.processingState != ProcessingState.completed;
      add(MusicEvent.audioPlaybackStateChanged(isPlaying: isPlaying));
    });
    _volumeSubscription = _audioPlayerService.volumeStream.listen((volume) {
      add(MusicEvent.setVolume(volume: volume));
    });
  }

  @override
  Future<void> close() {
    _playerStateSubscription?.cancel();
    _volumeSubscription?.cancel();
    return super.close();
  }

  Future<void> _onLoadMusic(
    LoadMusicEvent event,
    Emitter<MusicState> emit,
  ) async {
    emit(state.copyWith(status: MusicStatus.loading));
    try {
      final tracks = await _getAudioTracksUseCase.execute(
        sortType: state.currentSortType,
        sortOrder: state.currentSortOrder,
      );
      emit(
        state.copyWith(
          status: MusicStatus.success,
          audioTracks: tracks,
          filteredTracks: tracks,
          audioCount: tracks.length,
          activePlayingTrack:
              state.activePlayingTrack ??
              (tracks.isNotEmpty ? tracks.first : null),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: MusicStatus.error, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onFilterMusic(
    FilterMusicEvent event,
    Emitter<MusicState> emit,
  ) async {
    emit(state.copyWith(selectedFilterIndex: event.filterIndex));
    await _applySearchAndFilter(
      state.searchQuery,
      event.filterIndex,
      state.audioTracks,
      emit,
    );
  }

  Future<void> _onSearchMusic(
    SearchMusicEvent event,
    Emitter<MusicState> emit,
  ) async {
    emit(state.copyWith(searchQuery: event.query));
    List<LocalAudioTrack> baseTracks = state.audioTracks;
    if (baseTracks.isEmpty) {
      try {
        baseTracks = await _getAudioTracksUseCase.execute(
          sortType: state.currentSortType,
          sortOrder: state.currentSortOrder,
        );
        emit(state.copyWith(audioTracks: baseTracks));
      } catch (_) {}
    }
    await _applySearchAndFilter(
      event.query,
      state.selectedFilterIndex,
      baseTracks,
      emit,
    );
  }

  Future<void> _applySearchAndFilter(
    String query,
    int filterIndex,
    List<LocalAudioTrack> allTracks,
    Emitter<MusicState> emit,
  ) async {
    final result = await compute(_filterAndSortAudioTracksInIsolate, (
      tracks: allTracks,
      query: query,
      filterIndex: filterIndex,
    ));

    emit(
      state.copyWith(
        filteredTracks: result,
        selectedFilterIndex: filterIndex,
      ),
    );
  }

  Future<void> _onSortAudioMedia(
    SortAudioMediaEvent event,
    Emitter<MusicState> emit,
  ) async {
    emit(
      state.copyWith(
        currentSortType: event.sortType,
        currentSortOrder: event.sortOrder,
      ),
    );
    try {
      final sorted = await _getAudioTracksUseCase.execute(
        sortType: event.sortType,
        sortOrder: event.sortOrder,
      );
      emit(state.copyWith(audioTracks: sorted));
      await _applySearchAndFilter(
        state.searchQuery,
        state.selectedFilterIndex,
        sorted,
        emit,
      );
    } catch (e) {
      // handle error
    }
  }

  void _onToggleGridView(ToggleGridViewEvent event, Emitter<MusicState> emit) {
    emit(state.copyWith(isGridView: !state.isGridView));
  }

  Future<void> _onPlayTrack(
    PlayTrackEvent event,
    Emitter<MusicState> emit,
  ) async {
    try {
      await _audioPlayerService.playTrack(event.track);
      emit(
        state.copyWith(activePlayingTrack: event.track, isAudioPlaying: true),
      );
      try {
        await _recordPlayUseCase.execute(songId: event.track.id.toString());
      } catch (_) {}
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  Future<void> _onTogglePlayPause(
    TogglePlayPauseEvent event,
    Emitter<MusicState> emit,
  ) async {
    try {
      if (state.isAudioPlaying) {
        await _audioPlayerService.pause();
      } else {
        await _audioPlayerService.resume();
      }
    } catch (e) {
      // handle error
    }
  }

  void _onAudioPlaybackStateChanged(
    AudioPlaybackStateChangedEvent event,
    Emitter<MusicState> emit,
  ) {
    emit(state.copyWith(isAudioPlaying: event.isPlaying));
  }

  void _onSetVolume(SetVolumeEvent event, Emitter<MusicState> emit) {
    emit(state.copyWith(volume: event.volume));
  }
}

/// Helper function to filter and sort audio tracks off the main thread in a background Isolate
List<LocalAudioTrack> _filterAndSortAudioTracksInIsolate(({
  List<LocalAudioTrack> tracks,
  String query,
  int filterIndex,
}) params) {
  var result = params.tracks;
  if (params.query.isNotEmpty) {
    final q = params.query.toLowerCase();
    result = result
        .where(
          (t) =>
              t.title.toLowerCase().contains(q) ||
              t.artist.toLowerCase().contains(q) ||
              t.album.toLowerCase().contains(q),
        )
        .toList();
  }

  return switch (params.filterIndex) {
    1 => List.from(result)..sort((a, b) => a.album.toLowerCase().compareTo(b.album.toLowerCase())),
    2 => List.from(result)..sort((a, b) => a.artist.toLowerCase().compareTo(b.artist.toLowerCase())),
    3 => List.from(result)..sort((a, b) => a.path.toLowerCase().compareTo(b.path.toLowerCase())),
    _ => result,
  };
}
