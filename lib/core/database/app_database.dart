import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

import 'dart:io';

part 'app_database.g.dart';

// 1. Playlists Table
class Playlists extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get name => text()();

  TextColumn get formatTag => text().withDefault(const Constant('LOCAL'))();

  DateTimeColumn get createdAt => dateTime().nullable()();
}

// 2. PlaylistSongs Table (Relational table linking songs to playlists)
class PlaylistSongs extends Table {
  IntColumn get id => integer().autoIncrement()();

  // 1. integer().references(Playlists, #id, onDelete: KeyAction.cascade)()
  // This line establishes a Foreign Key relationship with cascade deletion:
  //
  // • integer(): Declares that this column stores an integer value (the ID of the playlist).
  //
  // • .references(Playlists, #id, ...): Tells SQLite that this column links to the
  //   primary key (#id) of the Playlists table.
  //
  // • onDelete: KeyAction.cascade: Defines what happens if the parent playlist is deleted.
  //   ◦ Why: If you delete a playlist from the Playlists table, SQLite will automatically
  //     delete all songs in PlaylistSongs that belong to that playlist. This prevents
  //     "orphan" records from staying in your database.
  IntColumn get playlistId =>
      integer().references(Playlists, #id, onDelete: KeyAction.cascade)();

  TextColumn get songId => text()();

  TextColumn get title => text()();

  TextColumn get artist => text().nullable()();

  TextColumn get duration => text().nullable()();

  TextColumn get path => text().nullable()();
}

// 3. Favorites Table
class Favorites extends Table {
  TextColumn get songId => text()();

  TextColumn get title => text()();

  TextColumn get artist => text().nullable()();

  DateTimeColumn get addedAt => dateTime().nullable()();

  // Why override primaryKey: Because these tables don't need an auto-incrementing integer ID
  // (since a song is uniquely identified by its songId), we explicitly define songId as the primary key
  // using the primaryKey getter.
  @override
  Set<Column> get primaryKey => {songId};
}

// 4. PlaybackStats Table (Most played, recently played, play count)
class PlaybackStats extends Table {
  TextColumn get songId => text()();

  IntColumn get playCount => integer().withDefault(const Constant(1))();

  DateTimeColumn get lastPlayedAt => dateTime().nullable()();

  BoolColumn get isRecent => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {songId};
}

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
