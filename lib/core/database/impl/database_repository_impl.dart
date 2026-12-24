import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/database/app_database.dart';
import 'package:maxler_player/core/database/api/database_repository.dart';

@LazySingleton(as: DatabaseRepository)
class DatabaseRepositoryImpl implements DatabaseRepository {
  final AppDatabase _db;

  DatabaseRepositoryImpl(this._db);

  // --- Playlists ---

  @override
  Stream<List<Playlist>> watchPlaylists() {
    return _db.select(_db.playlists).watch();
  }

  @override
  Future<List<Playlist>> getAllPlaylists() {
    return _db.select(_db.playlists).get();
  }

  @override
  Future<int> createPlaylist({
    required String name,
    String formatTag = 'LOCAL',
  }) {
    return _db.into(_db.playlists).insert(
          PlaylistsCompanion.insert(
            name: name,
            formatTag: Value(formatTag),
            createdAt: Value(DateTime.now()),
          ),
        );
  }

  @override
  Future<int> deletePlaylist(int playlistId) async {
    await (_db.delete(_db.playlistSongs)..where((s) => s.playlistId.equals(playlistId))).go();
    return (_db.delete(_db.playlists)..where((p) => p.id.equals(playlistId))).go();
  }

  // --- Playlist Songs ---

  @override
  Stream<List<PlaylistSong>> watchSongsForPlaylist(int playlistId) {
    return (_db.select(_db.playlistSongs)
          ..where((s) => s.playlistId.equals(playlistId)))
        .watch();
  }

  @override
  Future<int> addSongToPlaylist({
    required int playlistId,
    required String songId,
    required String title,
    String? artist,
    String? duration,
    String? path,
  }) {
    return _db.into(_db.playlistSongs).insert(
          PlaylistSongsCompanion.insert(
            playlistId: playlistId,
            songId: songId,
            title: title,
            artist: Value(artist),
            duration: Value(duration),
            path: Value(path),
          ),
        );
  }

  @override
  Future<List<PlaylistSong>> getSongsForPlaylist(int playlistId) {
    return (_db.select(_db.playlistSongs)
          ..where((s) => s.playlistId.equals(playlistId)))
        .get();
  }

  @override
  Future<int> removeSongFromPlaylist({
    required int playlistId,
    required String songId,
  }) {
    return (_db.delete(_db.playlistSongs)
          ..where((s) => s.playlistId.equals(playlistId) & s.songId.equals(songId)))
        .go();
  }

  // --- Favorites ---

  @override
  Stream<List<Favorite>> watchFavorites() {
    return _db.select(_db.favorites).watch();
  }

  @override
  Future<bool> isFavorite(String songId) async {
    final query = _db.select(_db.favorites)..where((f) => f.songId.equals(songId));
    final result = await query.getSingleOrNull();
    return result != null;
  }

  @override
  Future<void> toggleFavorite({
    required String songId,
    required String title,
    String? artist,
    String? album,
    String? path,
    int? durationMs,
    String? albumArtUri,
  }) async {
    final exists = await isFavorite(songId);
    if (exists) {
      await (_db.delete(_db.favorites)..where((f) => f.songId.equals(songId))).go();
    } else {
      await _db.into(_db.favorites).insert(
            FavoritesCompanion.insert(
              songId: songId,
              title: title,
              artist: Value(artist),
              album: Value(album),
              path: Value(path),
              durationMs: Value(durationMs),
              albumArtUri: Value(albumArtUri),
              addedAt: Value(DateTime.now()),
            ),
          );
    }
  }

  // --- Playback Stats (Most Played & Recent) ---

  @override
  Future<void> recordPlay({
    required String songId,
  }) async {
    final existing = await (_db.select(_db.playbackStats)
          ..where((s) => s.songId.equals(songId)))
        .getSingleOrNull();

    if (existing != null) {
      await (_db.update(_db.playbackStats)
            ..where((s) => s.songId.equals(songId)))
          .write(
        PlaybackStatsCompanion(
          playCount: Value(existing.playCount + 1),
          lastPlayedAt: Value(DateTime.now()),
          isRecent: const Value(true),
        ),
      );
    } else {
      await _db.into(_db.playbackStats).insert(
            PlaybackStatsCompanion.insert(
              songId: songId,
              playCount: const Value(1),
              lastPlayedAt: Value(DateTime.now()),
              isRecent: const Value(true),
            ),
          );
    }
  }

  @override
  Future<List<PlaybackStat>> getMostPlayed({int limit = 10}) =>
      _mostPlayed(limit).get();

  @override
  Stream<List<PlaybackStat>> watchMostPlayed({int limit = 10}) =>
      _mostPlayed(limit).watch();

  SimpleSelectStatement<PlaybackStats, PlaybackStat> _mostPlayed(int limit) =>
      _db.select(_db.playbackStats)
        ..where((stats) => stats.playCount.isBiggerThanValue(0))
        ..orderBy([(stats) => OrderingTerm.desc(stats.playCount)])
        ..limit(limit);

  @override
  Future<List<PlaybackStat>> getRecentPlayed({int limit = 10}) {
    return (_db.select(_db.playbackStats)
          ..where((s) => s.isRecent.equals(true))
          ..orderBy([(s) => OrderingTerm.desc(s.lastPlayedAt)])
          ..limit(limit))
        .get();
  }

  @override
  Future<void> clearHistory() async {
    await _db.delete(_db.playbackStats).go();
  }
}
