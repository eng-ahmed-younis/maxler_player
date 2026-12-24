import 'package:equatable/equatable.dart';
import 'package:maxler_player/core/constants/online_media/online_music_region.dart';
import 'package:maxler_player/core/constants/online_media/trending_time.dart';

sealed class OnlineMusicEvent extends Equatable {
  const OnlineMusicEvent();

  const factory OnlineMusicEvent.fetchOnlineTracks({
    TrendingTime time,
    String? genre,
  }) = FetchOnlineTracks;

  const factory OnlineMusicEvent.fetchTrendingArtists({int limit}) =
      FetchTrendingArtists;

  const factory OnlineMusicEvent.searchOnlineTracks(
    String query, {
    bool debounce,
  }) = SearchOnlineTracks;

  const factory OnlineMusicEvent.selectRegionFilter(OnlineMusicRegion region) =
      SelectRegionFilter;

  const factory OnlineMusicEvent.playOnlineTrack(String trackId) =
      PlayOnlineTrack;

  const factory OnlineMusicEvent.syncActiveTrack() = SyncActiveTrack;

  const factory OnlineMusicEvent.fetchMoreOnlineTracks() =
      FetchMoreOnlineTracks;

  @override
  List<Object?> get props => [];
}

final class FetchOnlineTracks extends OnlineMusicEvent {
  final TrendingTime time;
  final String? genre;

  const FetchOnlineTracks({this.time = TrendingTime.week, this.genre});

  @override
  List<Object?> get props => [time, genre];
}

final class FetchTrendingArtists extends OnlineMusicEvent {
  final int limit;

  const FetchTrendingArtists({this.limit = 10});

  @override
  List<Object?> get props => [limit];
}

final class SearchOnlineTracks extends OnlineMusicEvent {
  final String query;
  final bool debounce;

  const SearchOnlineTracks(this.query, {this.debounce = false});

  @override
  List<Object?> get props => [query, debounce];
}

final class SelectRegionFilter extends OnlineMusicEvent {
  final OnlineMusicRegion region;

  const SelectRegionFilter(this.region);

  @override
  List<Object?> get props => [region];
}

final class PlayOnlineTrack extends OnlineMusicEvent {
  final String trackId;

  const PlayOnlineTrack(this.trackId);

  @override
  List<Object?> get props => [trackId];
}

final class SyncActiveTrack extends OnlineMusicEvent {
  const SyncActiveTrack();

  @override
  List<Object?> get props => [];
}

final class FetchMoreOnlineTracks extends OnlineMusicEvent {
  const FetchMoreOnlineTracks();

  @override
  List<Object?> get props => [];
}
