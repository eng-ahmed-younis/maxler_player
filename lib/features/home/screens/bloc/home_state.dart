part of 'home_bloc.dart';

enum HomeStatus { initial, loading, success, error }

final class HomeState {
  final HomeStatus status;
  final bool isScanning;
  final bool isFirstRunEmpty;
  final int selectedCategoryFilterIndex;
  final AudioSortType currentSortType;
  final AudioSortOrder currentSortOrder;
  final bool isGridView;
  final List<LocalAudioTrack> audioTracks;
  final List<LocalVideoFile> videoFiles;
  final List<LocalAudioTrack> recentAudios;
  final List<LocalVideoFile> recentVideos;
  final int audioCount;
  final int videoCount;
  final int videoLibraryRevision;
  final LocalAudioTrack? activePlayingTrack;
  final bool isAudioPlaying;
  final double volume;
  final String searchQuery;
  final String? errorMessage;
  final AppSideEffect effect;
  final int effectId;

  const HomeState({
    this.status = HomeStatus.initial,
    this.isScanning = false,
    this.isFirstRunEmpty = true,
    this.selectedCategoryFilterIndex = 0,
    this.currentSortType = AudioSortType.dateAdded,
    this.currentSortOrder = AudioSortOrder.descending,
    this.isGridView = false,
    this.audioTracks = const [],
    this.videoFiles = const [],
    this.recentAudios = const [],
    this.recentVideos = const [],
    this.audioCount = 0,
    this.videoCount = 0,
    this.videoLibraryRevision = 0,
    this.activePlayingTrack = DefaultValues.defaultQuranTrack,
    this.isAudioPlaying = false,
    this.volume = 1.0,
    this.searchQuery = '',
    this.errorMessage,
    this.effect = AppSideEffect.none,
    this.effectId = DefaultValues.integer,
  });

  HomeState copyWith({
    HomeStatus? status,
    bool? isScanning,
    bool? isFirstRunEmpty,
    int? selectedCategoryFilterIndex,
    AudioSortType? currentSortType,
    AudioSortOrder? currentSortOrder,
    bool? isGridView,
    List<LocalAudioTrack>? audioTracks,
    List<LocalVideoFile>? videoFiles,
    List<LocalAudioTrack>? recentAudios,
    List<LocalVideoFile>? recentVideos,
    int? audioCount,
    int? videoCount,
    int? videoLibraryRevision,
    LocalAudioTrack? activePlayingTrack,
    bool? isAudioPlaying,
    double? volume,
    String? searchQuery,
    String? errorMessage,
    AppSideEffect? effect,
    int? effectId,
  }) {
    return HomeState(
      status: status ?? this.status,
      isScanning: isScanning ?? this.isScanning,
      isFirstRunEmpty: isFirstRunEmpty ?? this.isFirstRunEmpty,
      selectedCategoryFilterIndex:
          selectedCategoryFilterIndex ?? this.selectedCategoryFilterIndex,
      currentSortType: currentSortType ?? this.currentSortType,
      currentSortOrder: currentSortOrder ?? this.currentSortOrder,
      isGridView: isGridView ?? this.isGridView,
      audioTracks: audioTracks ?? this.audioTracks,
      videoFiles: videoFiles ?? this.videoFiles,
      recentAudios: recentAudios ?? this.recentAudios,
      recentVideos: recentVideos ?? this.recentVideos,
      audioCount: audioCount ?? this.audioCount,
      videoCount: videoCount ?? this.videoCount,
      videoLibraryRevision: videoLibraryRevision ?? this.videoLibraryRevision,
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
      other is HomeState &&
          runtimeType == other.runtimeType &&
          status == other.status &&
          isScanning == other.isScanning &&
          isFirstRunEmpty == other.isFirstRunEmpty &&
          selectedCategoryFilterIndex == other.selectedCategoryFilterIndex &&
          currentSortType == other.currentSortType &&
          currentSortOrder == other.currentSortOrder &&
          isGridView == other.isGridView &&
          listEquals(audioTracks, other.audioTracks) &&
          listEquals(videoFiles, other.videoFiles) &&
          listEquals(recentAudios, other.recentAudios) &&
          listEquals(recentVideos, other.recentVideos) &&
          audioCount == other.audioCount &&
          videoCount == other.videoCount &&
          videoLibraryRevision == other.videoLibraryRevision &&
          activePlayingTrack == other.activePlayingTrack &&
          isAudioPlaying == other.isAudioPlaying &&
          volume == other.volume &&
          searchQuery == other.searchQuery &&
          errorMessage == other.errorMessage &&
          effect == other.effect &&
          effectId == other.effectId;

  @override
  int get hashCode => Object.hashAll([
        status,
        isScanning,
        isFirstRunEmpty,
        selectedCategoryFilterIndex,
        currentSortType,
        currentSortOrder,
        isGridView,
        Object.hashAll(audioTracks),
        Object.hashAll(videoFiles),
        Object.hashAll(recentAudios),
        Object.hashAll(recentVideos),
        audioCount,
        videoCount,
        videoLibraryRevision,
        activePlayingTrack,
        isAudioPlaying,
        volume,
        searchQuery,
        errorMessage,
        effect,
        effectId,
      ]);
}
