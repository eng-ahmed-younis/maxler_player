import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/features/home/domain/usecase/get_audio_tracks_use_case.dart';
import 'recently_added_event.dart';
import 'recently_added_state.dart';

@injectable
class RecentlyAddedBloc extends Bloc<RecentlyAddedEvent, RecentlyAddedState> {
  final GetAudioTracksUseCase _getAudioTracksUseCase;

  RecentlyAddedBloc(this._getAudioTracksUseCase) : super(const RecentlyAddedState()) {
    on<LoadRecentlyAddedEvent>(_onLoadRecentlyAdded);
    on<SearchRecentlyAddedEvent>(_onSearchRecentlyAdded);
  }

  Future<void> _onLoadRecentlyAdded(
    LoadRecentlyAddedEvent event,
    Emitter<RecentlyAddedState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    try {
      final allTracks = await _getAudioTracksUseCase.execute();
      final sorted = List<LocalAudioTrack>.from(allTracks)
        ..sort((a, b) => b.id.compareTo(a.id));

      List<LocalAudioTrack> filtered = sorted;
      if (state.searchQuery.isNotEmpty) {
        final query = state.searchQuery.toLowerCase();
        filtered = sorted.where((t) {
          return t.title.toLowerCase().contains(query) ||
              t.artist.toLowerCase().contains(query) ||
              t.album.toLowerCase().contains(query);
        }).toList();
      }

      emit(state.copyWith(
        isLoading: false,
        recentTracks: sorted,
        filteredTracks: filtered,
      ));
    } catch (_) {
      emit(state.copyWith(isLoading: false));
    }
  }

  void _onSearchRecentlyAdded(
    SearchRecentlyAddedEvent event,
    Emitter<RecentlyAddedState> emit,
  ) {
    final query = event.query.toLowerCase();
    final filtered = state.recentTracks.where((t) {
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
