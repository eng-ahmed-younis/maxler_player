import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/domain/domain.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/request/search_tracks_request.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/model/online_track.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/repository/online_audio_repository.dart';

@lazySingleton
class SearchOnlineTracksUseCase {
  final OnlineAudioRepository _repository;

  SearchOnlineTracksUseCase(this._repository);

  Future<Result<List<OnlineTrack>>> execute({
    required SearchTracksRequest request,
    CancelToken? cancelToken,
  }) {
    return _repository.searchTracks(
      request: request,
      cancelToken: cancelToken,
    );
  }
}
