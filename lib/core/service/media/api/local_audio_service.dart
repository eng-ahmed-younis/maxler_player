import 'package:maxler_player/core/constants/sort/audio_sort_order.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_type.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/utils/default_values.dart';

abstract class LocalAudioService {
  /// Scans and returns all local audio tracks from device storage with optional sorting type and order.
  Future<List<LocalAudioTrack>> getAudioTracks({
    AudioSortType sortType = DefaultValues.defaultAudioSortType,
    AudioSortOrder sortOrder = DefaultValues.defaultAudioSortOrder,
  });

  /// Returns audio tracks filtered by a specific artist name.
  Future<List<LocalAudioTrack>> getAudioTracksByArtist(String artist);

  /// Returns audio tracks filtered by a specific album name.
  Future<List<LocalAudioTrack>> getAudioTracksByAlbum(String album);

  /// Searches local audio tracks matching a title, artist, or album query.
  Future<List<LocalAudioTrack>> searchAudio(String query);

  /// Returns the most recent audio tracks.
  Future<List<LocalAudioTrack>> getRecentAudios({int limit = 10});

  /// Returns total count of indexed audio tracks.
  Future<int> getAudioCount();

  /// Clears cached audio tracks before a fresh scan.
  void clearCache();
}
