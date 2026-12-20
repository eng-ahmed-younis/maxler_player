import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/domain/domain.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/request/feeling_lucky_tracks_request.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/model/online_track.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/repository/online_audio_repository.dart';

@lazySingleton
class GetFeelingLuckyTracksUseCase {
  final OnlineAudioRepository _repository;

  GetFeelingLuckyTracksUseCase(this._repository);

  Future<Result<List<OnlineTrack>>> execute({
    FeelingLuckyTracksRequest request = const FeelingLuckyTracksRequest(),
    CancelToken? cancelToken,
  }) {
    return _repository.getFeelingLuckyTracks(
      request: request,
      cancelToken: cancelToken,
    );
  }
}
