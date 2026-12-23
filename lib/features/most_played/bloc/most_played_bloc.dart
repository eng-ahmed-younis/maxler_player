import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/database/usecase/get_most_played_use_case.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/features/home/domain/usecase/get_audio_tracks_use_case.dart';

import 'most_played_event.dart';
import 'most_played_state.dart';

@injectable
class MostPlayedBloc extends Bloc<MostPlayedEvent, MostPlayedState> {
  final GetMostPlayedUseCase _getMostPlayedUseCase;
  final GetAudioTracksUseCase _getAudioTracksUseCase;

  MostPlayedBloc(
    this._getMostPlayedUseCase,
    this._getAudioTracksUseCase,
  ) : super(const MostPlayedState()) {
    on<LoadMostPlayedEvent>(_onLoadMostPlayed);
    on<SearchMostPlayedEvent>(_onSearchMostPlayed);
  }

  Future<void> _onLoadMostPlayed(
    LoadMostPlayedEvent event,
    Emitter<MostPlayedState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    try {
      final stats = await _getMostPlayedUseCase.execute(limit: 100);
      final allTracks = await _getAudioTracksUseCase.execute();

      final trackMap = <String, LocalAudioTrack>{};
      for (final track in allTracks) {
        trackMap[track.id.toString()] = track;
      }

      final countsMap = <int, int>{};
      final sortedTracks = <LocalAudioTrack>[];

      for (final stat in stats) {
        final track = trackMap[stat.songId];
        if (track != null) {
          countsMap[track.id] = stat.playCount;
          sortedTracks.add(track);
        }
      }

      // If no play stats recorded yet, show available tracks with default counts
      if (sortedTracks.isEmpty && allTracks.isNotEmpty) {
        for (var i = 0; i < allTracks.length; i++) {
          final t = allTracks[i];
          sortedTracks.add(t);
          countsMap[t.id] = 1;
        }
      }

      List<LocalAudioTrack> filtered = sortedTracks;
      if (state.searchQuery.isNotEmpty) {
        final query = state.searchQuery.toLowerCase();
        filtered = sortedTracks.where((t) {
          return t.title.toLowerCase().contains(query) ||
              t.artist.toLowerCase().contains(query) ||
              t.album.toLowerCase().contains(query);
        }).toList();
      }

      emit(state.copyWith(
        isLoading: false,
        mostPlayedTracks: sortedTracks,
        filteredTracks: filtered,
        playCounts: countsMap,
      ));
    } catch (_) {
      emit(state.copyWith(isLoading: false));
    }
  }

  void _onSearchMostPlayed(
    SearchMostPlayedEvent event,
    Emitter<MostPlayedState> emit,
  ) {
    final query = event.query.toLowerCase();
    final filtered = state.mostPlayedTracks.where((t) {
      return t.title.toLowerCase().contains(query) ||
          t.artist.toLowerCase().contains(query) ||
          t.album.toLowerCase().contains(query);
    }).toList();

    emit(state.copyWith(
      searchQuery: event.query,
      filteredTracks: filtered,
    ));
  }
}
