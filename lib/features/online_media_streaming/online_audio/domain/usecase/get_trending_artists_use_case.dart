import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/domain/domain.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/model/online_user.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/repository/online_audio_repository.dart';

@lazySingleton
class GetTrendingArtistsUseCase {
  final OnlineAudioRepository _repository;

  GetTrendingArtistsUseCase(this._repository);

  Future<Result<List<OnlineUser>>> execute({
    int limit = 10,
    CancelToken? cancelToken,
  }) {
    return _repository.getTrendingArtists(
      limit: limit,
      cancelToken: cancelToken,
    );
  }
}
