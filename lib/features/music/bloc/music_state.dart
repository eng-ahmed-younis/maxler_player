import 'package:maxler_player/core/constants/sort/audio_sort_order.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_type.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/utils/app_side_effect.dart';
import 'package:maxler_player/core/utils/default_values.dart';

enum MusicStatus { initial, loading, success, error }

class MusicState {
  final MusicStatus status;
  final int selectedFilterIndex;
  final AudioSortType currentSortType;
  final AudioSortOrder currentSortOrder;
  final bool isGridView;
  final List<LocalAudioTrack> audioTracks;
  final List<LocalAudioTrack> filteredTracks;
  final int audioCount;
  final LocalAudioTrack? activePlayingTrack;
  final bool isAudioPlaying;
  final double volume;
  final String searchQuery;
  final String? errorMessage;
  final AppSideEffect effect;
  final int effectId;

  const MusicState({
    this.status = MusicStatus.initial,
    this.selectedFilterIndex = 0,
    this.currentSortType = AudioSortType.dateAdded,
    this.currentSortOrder = AudioSortOrder.descending,
    this.isGridView = false,
    this.audioTracks = const [],
    this.filteredTracks = const [],
    this.audioCount = 0,
    this.activePlayingTrack,
    this.isAudioPlaying = false,
    this.volume = 1.0,
    this.searchQuery = '',
    this.errorMessage,
    this.effect = AppSideEffect.none,
    this.effectId = DefaultValues.integer,
  });

  MusicState copyWith({
    MusicStatus? status,
    int? selectedFilterIndex,
    AudioSortType? currentSortType,
    AudioSortOrder? currentSortOrder,
    bool? isGridView,
    List<LocalAudioTrack>? audioTracks,
    List<LocalAudioTrack>? filteredTracks,
    int? audioCount,
    LocalAudioTrack? activePlayingTrack,
    bool? isAudioPlaying,
    double? volume,
    String? searchQuery,
    String? errorMessage,
    AppSideEffect? effect,
    int? effectId,
  }) {
    return MusicState(
      status: status ?? this.status,
      selectedFilterIndex: selectedFilterIndex ?? this.selectedFilterIndex,
      currentSortType: currentSortType ?? this.currentSortType,
      currentSortOrder: currentSortOrder ?? this.currentSortOrder,
      isGridView: isGridView ?? this.isGridView,
      audioTracks: audioTracks ?? this.audioTracks,
      filteredTracks: filteredTracks ?? this.filteredTracks,
      audioCount: audioCount ?? this.audioCount,
      activePlayingTrack: activePlayingTrack ?? this.activePlayingTrack,
      isAudioPlaying: isAudioPlaying ?? this.isAudioPlaying,
      volume: volume ?? this.volume,
      searchQuery: searchQuery ?? this.searchQuery,
      errorMessage: errorMessage ?? this.errorMessage,
      effect: effect ?? this.effect,
      effectId: effectId ?? this.effectId,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MusicState &&
          runtimeType == other.runtimeType &&
          status == other.status &&
          selectedFilterIndex == other.selectedFilterIndex &&
          currentSortType == other.currentSortType &&
          currentSortOrder == other.currentSortOrder &&
          isGridView == other.isGridView &&
          audioCount == other.audioCount &&
          activePlayingTrack == other.activePlayingTrack &&
          isAudioPlaying == other.isAudioPlaying &&
          volume == other.volume &&
          searchQuery == other.searchQuery &&
          effect == other.effect &&
          effectId == other.effectId;

  @override
  int get hashCode => Object.hash(
        status,
        selectedFilterIndex,
        currentSortType,
        currentSortOrder,
        isGridView,
        audioCount,
        activePlayingTrack,
        isAudioPlaying,
        volume,
        searchQuery,
        effect,
        effectId,
      );
}
