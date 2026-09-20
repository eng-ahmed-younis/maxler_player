import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';
import 'package:maxler_player/features/home/domain/repository/home_repository.dart';

class HomeRecentMediaResult {
  final List<LocalAudioTrack> recentAudios;
  final List<LocalVideoFile> recentVideos;

  const HomeRecentMediaResult({
    required this.recentAudios,
    required this.recentVideos,
  });
}

@lazySingleton
class GetRecentMediaUseCase {
  final HomeRepository _repository;

  GetRecentMediaUseCase(this._repository);

  /// Executes fetching recent audio tracks and recent video files.
  Future<HomeRecentMediaResult> execute({int limit = 10}) async {
    final audiosFuture = _repository.getRecentAudios(limit: limit);
    final videosFuture = _repository.getRecentVideos(limit: limit);

    final results = await Future.wait([audiosFuture, videosFuture]);

    return HomeRecentMediaResult(
      recentAudios: results[0] as List<LocalAudioTrack>,
      recentVideos: results[1] as List<LocalVideoFile>,
    );
  }
}
