import 'package:maxler_player/core/constants/sort/audio_sort_order.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_type.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';
import 'package:maxler_player/core/utils/default_values.dart';

abstract class HomeRepository {
  /// Fetches all available local audio tracks.
  Future<List<LocalAudioTrack>> getAudioTracks({
    AudioSortType sortType = DefaultValues.defaultAudioSortType,
    AudioSortOrder sortOrder = DefaultValues.defaultAudioSortOrder,
  });

  /// Fetches all available local video files.
  Future<List<LocalVideoFile>> getVideoFiles();

  Stream<LocalVideoFile> scanVideos();

  Future<Map<String, LocalVideoFile>> findVideos(Set<String> identifiers);

  Future<int> getVideoCount();

  /// Filters local audio tracks by artist name.
  Future<List<LocalAudioTrack>> getAudioTracksByArtist(String artist);

  /// Filters local audio tracks by album title.
  Future<List<LocalAudioTrack>> getAudioTracksByAlbum(String album);

  /// Searches audio tracks matching a query.
  Future<List<LocalAudioTrack>> searchAudio(String query);

  /// Searches video files matching a query.
  Future<List<LocalVideoFile>> searchVideo(String query);

  /// Fetches recent audio tracks for Jump Back In section.
  Future<List<LocalAudioTrack>> getRecentAudios({int limit = 10});

  /// Fetches recent video files for Continue Watching section.
  Future<List<LocalVideoFile>> getRecentVideos({int limit = 10});

  /// Fetches total counts for indexed audio tracks and video files.
  Future<({int audioCount, int videoCount})> getMediaCounts();

  /// Renames a video file on disk and in the cached media store.
  Future<LocalVideoFile> renameVideo({
    required LocalVideoFile video,
    required String newName,
  });

  /// Deletes a video file from disk and in the cached media store.
  Future<void> deleteVideo({required LocalVideoFile video});

  /// Clears in-memory cache to force a fresh media scan.
  void clearCache();
}
