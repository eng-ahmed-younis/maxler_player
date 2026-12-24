import 'package:maxler_player/core/database/app_database.dart';

/// Database Repository API Interface
abstract class DatabaseRepository {
  // --- Playlists ---
  Stream<List<Playlist>> watchPlaylists();
  Future<List<Playlist>> getAllPlaylists();
  Future<int> createPlaylist({required String name, String formatTag = 'LOCAL'});
  Future<int> deletePlaylist(int playlistId);

  // --- Playlist Songs ---
  Stream<List<PlaylistSong>> watchSongsForPlaylist(int playlistId);
  Future<int> addSongToPlaylist({
    required int playlistId,
    required String songId,
    required String title,
    String? artist,
    String? duration,
    String? path,
  });
  Future<List<PlaylistSong>> getSongsForPlaylist(int playlistId);
  Future<int> removeSongFromPlaylist({
    required int playlistId,
    required String songId,
  });

  // --- Favorites ---
  Stream<List<Favorite>> watchFavorites();
  Future<bool> isFavorite(String songId);
  Future<void> toggleFavorite({
    required String songId,
    required String title,
    String? artist,
    String? album,
    String? path,
    int? durationMs,
    String? albumArtUri,
  });

  // --- Playback Stats (Most Played & Recent) ---
  Future<void> recordPlay({required String songId});
  Future<List<PlaybackStat>> getMostPlayed({int limit = 10});
  Stream<List<PlaybackStat>> watchMostPlayed({int limit = 10});
  Future<List<PlaybackStat>> getRecentPlayed({int limit = 10});
  Future<void> clearHistory();
}
