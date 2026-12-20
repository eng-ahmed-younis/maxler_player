import 'package:equatable/equatable.dart';
import 'package:maxler_player/core/constants/online_media/online_music_region.dart';
import 'package:maxler_player/core/domain/domain.dart';
import 'package:maxler_player/core/utils/app_side_effect.dart';
import 'package:maxler_player/core/utils/default_values.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/model/online_track.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/model/online_user.dart';

enum OnlineMusicStatus { initial, loading, success, failure }

class OnlineMusicState extends Equatable {
  final OnlineMusicStatus status;
  final List<OnlineTrack> tracks;
  final List<OnlineUser> artists;
  final OnlineMusicRegion selectedRegion;
  final String searchQuery;
  final String? activePlayingTrackId;
  final String? errorMessage;
  final Failure? failure;
  final AppSideEffect effect;
  final int effectId;
  final bool isFetchingMore;
  final bool hasReachedMax;

  const OnlineMusicState({
    this.status = OnlineMusicStatus.initial,
    this.tracks = const [],
    this.artists = const [],
    this.selectedRegion = OnlineMusicRegion.all,
    this.searchQuery = '',
    this.activePlayingTrackId,
    this.errorMessage,
    this.failure,
    this.effect = AppSideEffect.none,
    this.effectId = DefaultValues.integer,
    this.isFetchingMore = false,
    this.hasReachedMax = false,
  });

  OnlineMusicState copyWith({
    OnlineMusicStatus? status,
    List<OnlineTrack>? tracks,
    List<OnlineUser>? artists,
    OnlineMusicRegion? selectedRegion,
    String? searchQuery,
    String? activePlayingTrackId,
    String? errorMessage,
    Failure? failure,
    AppSideEffect? effect,
    int? effectId,
    bool? isFetchingMore,
    bool? hasReachedMax,
  }) {
    return OnlineMusicState(
      status: status ?? this.status,
      tracks: tracks ?? this.tracks,
      artists: artists ?? this.artists,
      selectedRegion: selectedRegion ?? this.selectedRegion,
      searchQuery: searchQuery ?? this.searchQuery,
      activePlayingTrackId: activePlayingTrackId ?? this.activePlayingTrackId,
      errorMessage: errorMessage,
      failure: failure ?? this.failure,
      effect: effect ?? this.effect,
      effectId: effectId ?? this.effectId,
      isFetchingMore: isFetchingMore ?? this.isFetchingMore,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }

  @override
  List<Object?> get props => [
        status,
        tracks,
        artists,
        selectedRegion,
        searchQuery,
        activePlayingTrackId,
        errorMessage,
        failure,
        effect,
        effectId,
        isFetchingMore,
        hasReachedMax,
      ];
}
