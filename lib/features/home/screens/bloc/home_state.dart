part of 'home_bloc.dart';

enum HomeStatus { initial, loading, success, error }

final class HomeState {
  final HomeStatus status;
  final bool isFirstRunEmpty;
  final List<LocalAudioTrack> audioTracks;
  final List<LocalVideoFile> videoFiles;
  final List<LocalAudioTrack> recentAudios;
  final List<LocalVideoFile> recentVideos;
  final int audioCount;
  final int videoCount;
  final LocalAudioTrack? activePlayingTrack;
  final bool isAudioPlaying;
  final double volume;
  final String searchQuery;
  final String? errorMessage;
  final AppSideEffect effect;
  final int effectId;

  const HomeState({
    this.status = HomeStatus.initial,
    this.isFirstRunEmpty = true,
    this.audioTracks = const [],
    this.videoFiles = const [],
    this.recentAudios = const [],
    this.recentVideos = const [],
    this.audioCount = 0,
    this.videoCount = 0,
    this.activePlayingTrack,
    this.isAudioPlaying = false,
    this.volume = 1.0,
    this.searchQuery = '',
    this.errorMessage,
    this.effect = AppSideEffect.none,
    this.effectId = DefaultValues.integer,
  });

  HomeState copyWith({
    HomeStatus? status,
    bool? isFirstRunEmpty,
    List<LocalAudioTrack>? audioTracks,
    List<LocalVideoFile>? videoFiles,
    List<LocalAudioTrack>? recentAudios,
    List<LocalVideoFile>? recentVideos,
    int? audioCount,
    int? videoCount,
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
      isFirstRunEmpty: isFirstRunEmpty ?? this.isFirstRunEmpty,
      audioTracks: audioTracks ?? this.audioTracks,
      videoFiles: videoFiles ?? this.videoFiles,
      recentAudios: recentAudios ?? this.recentAudios,
      recentVideos: recentVideos ?? this.recentVideos,
      audioCount: audioCount ?? this.audioCount,
      videoCount: videoCount ?? this.videoCount,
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
          isFirstRunEmpty == other.isFirstRunEmpty &&
          audioCount == other.audioCount &&
          videoCount == other.videoCount &&
          activePlayingTrack == other.activePlayingTrack &&
          isAudioPlaying == other.isAudioPlaying &&
          volume == other.volume &&
          searchQuery == other.searchQuery &&
          effect == other.effect &&
          effectId == other.effectId;

  @override
  int get hashCode => Object.hash(
        status,
        isFirstRunEmpty,
        audioCount,
        videoCount,
        activePlayingTrack,
        isAudioPlaying,
        volume,
        searchQuery,
        effect,
        effectId,
      );
}
