import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/domain/domain.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/request/trending_tracks_request.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/model/online_track.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/repository/online_audio_repository.dart';

@lazySingleton
class GetTrendingTracksUseCase {
  final OnlineAudioRepository _repository;

  GetTrendingTracksUseCase(this._repository);

  Future<Result<List<OnlineTrack>>> execute({
    TrendingTracksRequest request = const TrendingTracksRequest(),
    CancelToken? cancelToken,
  }) {
    return _repository.getTrendingTracks(
      request: request,
      cancelToken: cancelToken,
    );
  }
}
