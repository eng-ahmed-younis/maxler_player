import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/database/api/database_repository.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';
import 'package:maxler_player/core/service/media/video_resume_store.dart';
import 'package:maxler_player/features/home/domain/repository/home_repository.dart';

class HomeRecentMediaResult {
  final List<LocalAudioTrack> recentAudios;
  final List<LocalVideoFile> recentVideos;
  final List<LocalVideoFile> inProgressVideos;

  const HomeRecentMediaResult({
    required this.recentAudios,
    required this.recentVideos,
    this.inProgressVideos = const [],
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
    final resume = await VideoResumeStore.recent().catchError(
      (Object _, StackTrace _) => <VideoResumeEntry>[],
    );
    final stats = await _databaseRepository.getRecentPlayed(limit: limit);

    if (stats.isEmpty && resume.isEmpty) {
      return const HomeRecentMediaResult(
        recentAudios: [],
        recentVideos: [],
      );
    }

    final audios = stats.isEmpty
        ? const <LocalAudioTrack>[]
        : await _repository.getAudioTracks();
    final audioMap = {for (final audio in audios) audio.id.toString(): audio};
    final pendingVideoIds = {
      for (final stat in stats)
        if (!audioMap.containsKey(stat.songId)) stat.songId,
    };
    final videoMap = await _repository.findVideos({
      ...pendingVideoIds,
      for (final entry in resume.take(limit)) entry.id,
    });
    final inProgressVideos = [
      for (final entry in resume.take(limit))
        ?videoMap[entry.id],
    ];

    final recentAudios = <LocalAudioTrack>[];
    final recentVideos = <LocalVideoFile>[...inProgressVideos];

    for (final stat in stats) {
      final audio = audioMap[stat.songId];
      if (audio != null) {
        recentAudios.add(audio);
      } else {
        final video = videoMap[stat.songId];
        if (video != null && !recentVideos.contains(video)) {
          recentVideos.add(video);
        }
      }
    }

    return HomeRecentMediaResult(
      recentAudios: recentAudios,
      recentVideos: recentVideos,
      inProgressVideos: inProgressVideos,
    );
  }
}
