import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/database/app_database.dart';
import 'package:maxler_player/core/database/usecase/get_favorite_tracks_use_case.dart';
import 'package:maxler_player/core/database/usecase/toggle_favorite_use_case.dart';
import 'package:maxler_player/core/database/usecase/watch_favorites_use_case.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';

import 'favorites_event.dart';
import 'favorites_state.dart';

@injectable
class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  final GetFavoriteTracksUseCase _getFavoriteTracksUseCase;
  final WatchFavoritesUseCase _watchFavoritesUseCase;
  final ToggleFavoriteUseCase _toggleFavoriteUseCase;
  StreamSubscription<List<Favorite>>? _favoritesSubscription;

  FavoritesBloc(
    this._getFavoriteTracksUseCase,
    this._watchFavoritesUseCase,
    this._toggleFavoriteUseCase,
  ) : super(const FavoritesState()) {
    on<LoadFavoritesEvent>(_onLoadFavorites);
    on<ToggleFavoriteTrackEvent>(_onToggleFavoriteTrack);
    on<SearchFavoritesEvent>(_onSearchFavorites);

    _subscribeToFavorites();
  }

  void _subscribeToFavorites() {
    _favoritesSubscription = _watchFavoritesUseCase.execute().listen((_) {
      add(const LoadFavoritesEvent());
    });
  }

  @override
  Future<void> close() {
    _favoritesSubscription?.cancel();
    return super.close();
  }

  Future<void> _onLoadFavorites(
    LoadFavoritesEvent event,
    Emitter<FavoritesState> emit,
  ) async {
    try {
      final favTracks = await _getFavoriteTracksUseCase.execute();

      List<LocalAudioTrack> filtered = favTracks;
      if (state.searchQuery.isNotEmpty) {
        final query = state.searchQuery.toLowerCase();
        filtered = favTracks.where((t) {
          return t.title.toLowerCase().contains(query) ||
              t.artist.toLowerCase().contains(query) ||
              t.album.toLowerCase().contains(query);
        }).toList();
      }

      emit(state.copyWith(
        isLoading: false,
        favoriteTracks: favTracks,
        filteredTracks: filtered,
      ));
    } catch (_) {
      emit(state.copyWith(isLoading: false));
    }
  }

  Future<void> _onToggleFavoriteTrack(
    ToggleFavoriteTrackEvent event,
    Emitter<FavoritesState> emit,
  ) async {
    await _toggleFavoriteUseCase.execute(
      songId: event.track.id.toString(),
      title: event.track.title,
      artist: event.track.artist,
      album: event.track.album,
      path: event.track.path,
      durationMs: event.track.durationMs,
      albumArtUri: event.track.albumArtUri,
    );
  }

  void _onSearchFavorites(
    SearchFavoritesEvent event,
    Emitter<FavoritesState> emit,
  ) {
    final query = event.query.toLowerCase();
    final filtered = state.favoriteTracks.where((t) {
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
