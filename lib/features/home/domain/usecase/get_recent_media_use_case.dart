import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/database/api/database_repository.dart';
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
  final DatabaseRepository _databaseRepository;

  GetRecentMediaUseCase(
    this._repository,
    this._databaseRepository,
  );

  /// Executes fetching recent audio tracks and recent video files from playback history database.
  Future<HomeRecentMediaResult> execute({int limit = 10}) async {
    final stats = await _databaseRepository.getRecentPlayed(limit: limit);

    if (stats.isEmpty) {
      return const HomeRecentMediaResult(
        recentAudios: [],
        recentVideos: [],
      );
    }

    final audiosFuture = _repository.getAudioTracks();
    final videosFuture = _repository.getVideoFiles();

    final results = await Future.wait([audiosFuture, videosFuture]);
    final allAudios = results[0] as List<LocalAudioTrack>;
    final allVideos = results[1] as List<LocalVideoFile>;

    final audioMap = <String, LocalAudioTrack>{};
    for (final a in allAudios) {
      audioMap[a.id.toString()] = a;
    }

    final videoMap = <String, LocalVideoFile>{};
    for (final v in allVideos) {
      videoMap[v.id.toString()] = v;
      videoMap[v.path] = v;
    }

    final recentAudios = <LocalAudioTrack>[];
    final recentVideos = <LocalVideoFile>[];

    for (final stat in stats) {
      final audio = audioMap[stat.songId];
      if (audio != null) {
        recentAudios.add(audio);
      } else {
        final video = videoMap[stat.songId];
        if (video != null) {
          recentVideos.add(video);
        }
      }
    }

    return HomeRecentMediaResult(
      recentAudios: recentAudios,
      recentVideos: recentVideos,
    );
  }
}
