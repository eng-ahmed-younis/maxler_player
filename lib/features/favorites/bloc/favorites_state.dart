import 'package:equatable/equatable.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';

final class FavoritesState extends Equatable {
  final bool isLoading;
  final List<LocalAudioTrack> favoriteTracks;
  final List<LocalAudioTrack> filteredTracks;
  final String searchQuery;

  const FavoritesState({
    this.isLoading = true,
    this.favoriteTracks = const [],
    this.filteredTracks = const [],
    this.searchQuery = '',
  });

  FavoritesState copyWith({
    bool? isLoading,
    List<LocalAudioTrack>? favoriteTracks,
    List<LocalAudioTrack>? filteredTracks,
    String? searchQuery,
  }) {
    return FavoritesState(
      isLoading: isLoading ?? this.isLoading,
      favoriteTracks: favoriteTracks ?? this.favoriteTracks,
      filteredTracks: filteredTracks ?? this.filteredTracks,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [
        isLoading,
        favoriteTracks,
        filteredTracks,
        searchQuery,
      ];
}
