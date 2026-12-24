import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';
import 'package:maxler_player/features/home/domain/repository/home_repository.dart';

@lazySingleton
class GetVideoFilesUseCase {
  final HomeRepository _repository;

  GetVideoFilesUseCase(this._repository);

  /// Fetches the recent videos shown on Home.
  Future<List<LocalVideoFile>> execute() {
    return _repository.getVideoFiles();
  }

  Future<int> count() => _repository.getVideoCount();

  Future<({int count, int bytes})> summarizeStorage() async {
    var count = 0;
    var bytes = 0;
    await for (final video in _repository.scanVideos()) {
      count++;
      bytes += video.fileSize;
    }
    return (count: count, bytes: bytes);
  }

  /// Renames a local video file.
  Future<LocalVideoFile> renameVideo({
    required LocalVideoFile video,
    required String newName,
  }) {
    return _repository.renameVideo(video: video, newName: newName);
  }

  /// Deletes a local video file.
  Future<void> deleteVideo({required LocalVideoFile video}) {
    return _repository.deleteVideo(video: video);
  }
}
