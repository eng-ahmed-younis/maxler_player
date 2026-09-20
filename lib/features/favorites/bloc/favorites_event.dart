import 'package:equatable/equatable.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';

sealed class FavoritesEvent extends Equatable {
  const FavoritesEvent();

  @override
  List<Object?> get props => [];
}

final class LoadFavoritesEvent extends FavoritesEvent {
  const LoadFavoritesEvent();
}

final class ToggleFavoriteTrackEvent extends FavoritesEvent {
  final LocalAudioTrack track;

  const ToggleFavoriteTrackEvent({required this.track});

  @override
  List<Object?> get props => [track];
}

final class SearchFavoritesEvent extends FavoritesEvent {
  final String query;

  const SearchFavoritesEvent({required this.query});

  @override
  List<Object?> get props => [query];
}
