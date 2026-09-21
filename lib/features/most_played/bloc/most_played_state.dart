import 'package:equatable/equatable.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';

final class MostPlayedState extends Equatable {
  final bool isLoading;
  final List<LocalAudioTrack> mostPlayedTracks;
  final List<LocalAudioTrack> filteredTracks;
  final Map<int, int> playCounts;
  final String searchQuery;

  const MostPlayedState({
    this.isLoading = true,
    this.mostPlayedTracks = const [],
    this.filteredTracks = const [],
    this.playCounts = const {},
    this.searchQuery = '',
  });

  MostPlayedState copyWith({
    bool? isLoading,
    List<LocalAudioTrack>? mostPlayedTracks,
    List<LocalAudioTrack>? filteredTracks,
    Map<int, int>? playCounts,
    String? searchQuery,
  }) {
    return MostPlayedState(
      isLoading: isLoading ?? this.isLoading,
      mostPlayedTracks: mostPlayedTracks ?? this.mostPlayedTracks,
      filteredTracks: filteredTracks ?? this.filteredTracks,
      playCounts: playCounts ?? this.playCounts,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [
        isLoading,
        mostPlayedTracks,
        filteredTracks,
        playCounts,
        searchQuery,
      ];
}
