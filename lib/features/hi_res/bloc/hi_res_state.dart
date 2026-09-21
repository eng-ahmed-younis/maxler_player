import 'package:equatable/equatable.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';

final class HiResState extends Equatable {
  final bool isLoading;
  final List<LocalAudioTrack> hiResTracks;
  final List<LocalAudioTrack> filteredTracks;
  final String selectedCodec;
  final String searchQuery;
  final String totalSizeFormatted;

  const HiResState({
    this.isLoading = true,
    this.hiResTracks = const [],
    this.filteredTracks = const [],
    this.selectedCodec = 'all',
    this.searchQuery = '',
    this.totalSizeFormatted = '0 MB',
  });

  HiResState copyWith({
    bool? isLoading,
    List<LocalAudioTrack>? hiResTracks,
    List<LocalAudioTrack>? filteredTracks,
    String? selectedCodec,
    String? searchQuery,
    String? totalSizeFormatted,
  }) {
    return HiResState(
      isLoading: isLoading ?? this.isLoading,
      hiResTracks: hiResTracks ?? this.hiResTracks,
      filteredTracks: filteredTracks ?? this.filteredTracks,
      selectedCodec: selectedCodec ?? this.selectedCodec,
      searchQuery: searchQuery ?? this.searchQuery,
      totalSizeFormatted: totalSizeFormatted ?? this.totalSizeFormatted,
    );
  }

  @override
  List<Object?> get props => [
        isLoading,
        hiResTracks,
        filteredTracks,
        selectedCodec,
        searchQuery,
        totalSizeFormatted,
      ];
}
