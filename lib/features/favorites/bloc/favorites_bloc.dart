import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/database/api/database_repository.dart';
import 'package:maxler_player/core/database/app_database.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/features/home/domain/usecase/get_audio_tracks_use_case.dart';

import 'favorites_event.dart';
import 'favorites_state.dart';

@injectable
class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  final DatabaseRepository _databaseRepository;
  final GetAudioTracksUseCase _getAudioTracksUseCase;
  StreamSubscription<List<Favorite>>? _favoritesSubscription;

  FavoritesBloc(
    this._databaseRepository,
    this._getAudioTracksUseCase,
  ) : super(const FavoritesState()) {
    on<LoadFavoritesEvent>(_onLoadFavorites);
    on<ToggleFavoriteTrackEvent>(_onToggleFavoriteTrack);
    on<SearchFavoritesEvent>(_onSearchFavorites);

    _subscribeToFavorites();
  }

  void _subscribeToFavorites() {
    _favoritesSubscription = _databaseRepository.watchFavorites().listen((favorites) async {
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
      final allTracks = await _getAudioTracksUseCase.execute();
      final favoritesList = await _databaseRepository.watchFavorites().first;
      final favSongIds = favoritesList.map((f) => f.songId).toSet();

      final favTracks = allTracks.where((track) => favSongIds.contains(track.id.toString())).toList();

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
    await _databaseRepository.toggleFavorite(
      songId: event.track.id.toString(),
      title: event.track.title,
      artist: event.track.artist,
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
