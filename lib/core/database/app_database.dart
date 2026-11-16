import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables/favorites_table.dart';
import 'tables/playback_stats_table.dart';
import 'tables/playlist_songs_table.dart';
import 'tables/playlists_table.dart';

export 'tables/favorites_table.dart';
export 'tables/playback_stats_table.dart';
export 'tables/playlist_songs_table.dart';
export 'tables/playlists_table.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [Playlists, PlaylistSongs, Favorites, PlaybackStats])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}

// Opens the SQLite database connection lazily in a background isolate.
//
// • LazyDatabase: Delays opening the database file until the first query or write operation.
// • getApplicationDocumentsDirectory(): Retrieves the secure app documents folder on device storage.
// • File(...): Points to 'maxler_player.sqlite' file where SQLite stores data persistently.
// • NativeDatabase.createInBackground(...): Runs SQLite operations on a background worker thread
//   to prevent any UI stutter or jank on the main thread.
LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'maxler_player.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
