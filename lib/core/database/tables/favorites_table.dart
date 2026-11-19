import 'package:drift/drift.dart';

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
