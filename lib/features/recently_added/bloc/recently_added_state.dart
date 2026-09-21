import 'package:equatable/equatable.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';

final class RecentlyAddedState extends Equatable {
  final bool isLoading;
  final List<LocalAudioTrack> recentTracks;
  final List<LocalAudioTrack> filteredTracks;
  final String searchQuery;

  const RecentlyAddedState({
    this.isLoading = true,
    this.recentTracks = const [],
    this.filteredTracks = const [],
    this.searchQuery = '',
  });

  RecentlyAddedState copyWith({
    bool? isLoading,
    List<LocalAudioTrack>? recentTracks,
    List<LocalAudioTrack>? filteredTracks,
    String? searchQuery,
  }) {
    return RecentlyAddedState(
      isLoading: isLoading ?? this.isLoading,
      recentTracks: recentTracks ?? this.recentTracks,
      filteredTracks: filteredTracks ?? this.filteredTracks,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [isLoading, recentTracks, filteredTracks, searchQuery];
}
