import 'package:dio/dio.dart';
import 'package:maxler_player/core/domain/domain.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/request/feeling_lucky_tracks_request.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/request/latest_tracks_request.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/request/recommended_tracks_request.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/request/search_tracks_request.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/request/trending_tracks_request.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/model/online_track.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/model/online_user.dart';

abstract interface class OnlineAudioRepository {
  Future<Result<List<OnlineTrack>>> getTrendingTracks({
    required TrendingTracksRequest request,
    CancelToken? cancelToken,
  });

  Future<Result<List<OnlineTrack>>> searchTracks({
    required SearchTracksRequest request,
    CancelToken? cancelToken,
  });

  Future<Result<List<OnlineTrack>>> getLatestTracks({
    required LatestTracksRequest request,
    CancelToken? cancelToken,
  });

  Future<Result<List<OnlineTrack>>> getRecommendedTracks({
    required RecommendedTracksRequest request,
    CancelToken? cancelToken,
  });

  Future<Result<List<OnlineTrack>>> getFeelingLuckyTracks({
    required FeelingLuckyTracksRequest request,
    CancelToken? cancelToken,
  });

  Future<Result<List<OnlineUser>>> getTrendingArtists({
    int limit = 10,
    CancelToken? cancelToken,
  });
}
