import 'package:drift/drift.dart';

import 'playlists_table.dart';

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
