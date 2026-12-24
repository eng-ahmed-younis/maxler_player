import 'package:maxler_player/core/service/media/model/local_video_file.dart';

abstract class LocalVideoService {
  /// Returns up to ten recent videos for the home preview.
  Future<List<LocalVideoFile>> getVideoFiles();

  Stream<LocalVideoFile> scanVideos();

  Stream<LocalVideoFile> searchVideos(String query);

  Future<Map<String, LocalVideoFile>> findVideos(Set<String> identifiers);

  /// Searches local video files matching a title query.
  Future<List<LocalVideoFile>> searchVideo(String query);

  /// Returns the most recent video files.
  Future<List<LocalVideoFile>> getRecentVideos({int limit = 10});

  /// Returns total count of indexed video files.
  Future<int> getVideoCount();

  /// Renames a video file on disk and updates in-memory cache.
  Future<LocalVideoFile> renameVideo({
    required LocalVideoFile video,
    required String newName,
  });

  /// Deletes a video file from disk and updates in-memory cache.
  Future<void> deleteVideo({required LocalVideoFile video});

  /// Clears the cached video album lookup before a fresh scan.
  void clearCache();
}
