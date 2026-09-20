import 'package:maxler_player/core/constants/sort/audio_sort_order.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_type.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';
import 'package:maxler_player/core/utils/default_values.dart';

abstract class LocalMediaService {
  /// Scans and returns all local audio tracks from device storage with optional sorting type and order.
  Future<List<LocalAudioTrack>> getAudioTracks({
    AudioSortType sortType = DefaultValues.defaultAudioSortType,
    AudioSortOrder sortOrder = DefaultValues.defaultAudioSortOrder,
  });

  /// Scans and returns all local video files from device storage.
  Future<List<LocalVideoFile>> getVideoFiles();

  /// Returns audio tracks filtered by a specific artist name.
  Future<List<LocalAudioTrack>> getAudioTracksByArtist(String artist);

  /// Returns audio tracks filtered by a specific album name.
  Future<List<LocalAudioTrack>> getAudioTracksByAlbum(String album);

  /// Searches local audio tracks matching a title, artist, or album query.
  Future<List<LocalAudioTrack>> searchAudio(String query);

  /// Searches local video files matching a title query.
  Future<List<LocalVideoFile>> searchVideo(String query);

  /// Returns the most recent audio tracks.
  Future<List<LocalAudioTrack>> getRecentAudios({int limit = 10});

  /// Returns the most recent video files.
  Future<List<LocalVideoFile>> getRecentVideos({int limit = 10});

  /// Returns total count of indexed audio tracks.
  Future<int> getAudioCount();

  /// Returns total count of indexed video files.
  Future<int> getVideoCount();

  /// Renames a video file on disk and updates in-memory cache.
  Future<LocalVideoFile> renameVideo({
    required LocalVideoFile video,
    required String newName,
  });

  /// Deletes a video file from disk and updates in-memory cache.
  Future<void> deleteVideo({required LocalVideoFile video});

  /// Clears in-memory cached audio and video lists forcing a fresh device scan.
  void clearCache();
}
