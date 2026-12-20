import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/domain/domain.dart';
import 'package:maxler_player/core/network/network.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/datasource/remote/api/online_audio_remote_datasource.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/request/feeling_lucky_tracks_request.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/request/latest_tracks_request.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/request/recommended_tracks_request.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/request/search_tracks_request.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/request/trending_tracks_request.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/mapper/online_user_mapper.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/mappers/online_track_mapper.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/model/online_track.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/model/online_user.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/repository/online_audio_repository.dart';

@LazySingleton(as: OnlineAudioRepository)
class OnlineAudioRepositoryImpl implements OnlineAudioRepository {
  final OnlineAudioRemoteDataSource _remoteDataSource;

  OnlineAudioRepositoryImpl(this._remoteDataSource);

  @override
  Future<Result<List<OnlineTrack>>> getTrendingTracks({
    required TrendingTracksRequest request,
    CancelToken? cancelToken,
  }) async {
    try {
      final dtos = await _remoteDataSource.getTrendingTracks(
        request: request,
        cancelToken: cancelToken,
      );
      final domainTracks = dtos.map((dto) => dto.toDomain()).toList();
      return Success(domainTracks);
    } catch (e) {
      final failure = NetworkError.fromException(e).toFailure();
      return Error(failure);
    }
  }

  @override
  Future<Result<List<OnlineTrack>>> searchTracks({
    required SearchTracksRequest request,
    CancelToken? cancelToken,
  }) async {
    try {
      final dtos = await _remoteDataSource.searchTracks(
        request: request,
        cancelToken: cancelToken,
      );
      final domainTracks = dtos.map((dto) => dto.toDomain()).toList();
      return Success(domainTracks);
    } catch (e) {
      final failure = NetworkError.fromException(e).toFailure();
      return Error(failure);
    }
  }

  @override
  Future<Result<List<OnlineTrack>>> getLatestTracks({
    required LatestTracksRequest request,
    CancelToken? cancelToken,
  }) async {
    try {
      final dtos = await _remoteDataSource.getLatestTracks(
        request: request,
        cancelToken: cancelToken,
      );
      final domainTracks = dtos.map((dto) => dto.toDomain()).toList();
      return Success(domainTracks);
    } catch (e) {
      final failure = NetworkError.fromException(e).toFailure();
      return Error(failure);
    }
  }

  @override
  Future<Result<List<OnlineTrack>>> getRecommendedTracks({
    required RecommendedTracksRequest request,
    CancelToken? cancelToken,
  }) async {
    try {
      final dtos = await _remoteDataSource.getRecommendedTracks(
        request: request,
        cancelToken: cancelToken,
      );
      final domainTracks = dtos.map((dto) => dto.toDomain()).toList();
      return Success(domainTracks);
    } catch (e) {
      final failure = NetworkError.fromException(e).toFailure();
      return Error(failure);
    }
  }

  @override
  Future<Result<List<OnlineTrack>>> getFeelingLuckyTracks({
    required FeelingLuckyTracksRequest request,
    CancelToken? cancelToken,
  }) async {
    try {
      final dtos = await _remoteDataSource.getFeelingLuckyTracks(
        request: request,
        cancelToken: cancelToken,
      );
      final domainTracks = dtos.map((dto) => dto.toDomain()).toList();
      return Success(domainTracks);
    } catch (e) {
      final failure = NetworkError.fromException(e).toFailure();
      return Error(failure);
    }
  }

  @override
  Future<Result<List<OnlineUser>>> getTrendingArtists({
    int limit = 10,
    CancelToken? cancelToken,
  }) async {
    try {
      final dtos = await _remoteDataSource.getTrendingArtists(
        limit: limit,
        cancelToken: cancelToken,
      );
      final domainUsers = dtos.map((dto) => dto.toDomain()).toList();
      return Success(domainUsers);
    } catch (e) {
      final failure = NetworkError.fromException(e).toFailure();
      return Error(failure);
    }
  }
}
