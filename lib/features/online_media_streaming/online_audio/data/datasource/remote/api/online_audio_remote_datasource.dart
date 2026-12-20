import 'package:dio/dio.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/request/feeling_lucky_tracks_request.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/request/latest_tracks_request.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/request/recommended_tracks_request.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/request/search_tracks_request.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/request/trending_tracks_request.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/online_user_dto.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/response/online_track_dto.dart';

abstract interface class OnlineAudioRemoteDataSource {
  Future<List<OnlineTrackDto>> getTrendingTracks({
    required TrendingTracksRequest request,
    CancelToken? cancelToken,
  });

  Future<List<OnlineTrackDto>> searchTracks({
    required SearchTracksRequest request,
    CancelToken? cancelToken,
  });

  Future<List<OnlineTrackDto>> getLatestTracks({
    required LatestTracksRequest request,
    CancelToken? cancelToken,
  });

  Future<List<OnlineTrackDto>> getRecommendedTracks({
    required RecommendedTracksRequest request,
    CancelToken? cancelToken,
  });

  Future<List<OnlineTrackDto>> getFeelingLuckyTracks({
    required FeelingLuckyTracksRequest request,
    CancelToken? cancelToken,
  });

  Future<List<OnlineUserDto>> getTrendingArtists({
    int limit = 10,
    CancelToken? cancelToken,
  });
}
