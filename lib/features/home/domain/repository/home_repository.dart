import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';

abstract class HomeRepository {
  /// Fetches all available local audio tracks.
  Future<List<LocalAudioTrack>> getAudioTracks();

  /// Fetches all available local video files.
  Future<List<LocalVideoFile>> getVideoFiles();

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
}
