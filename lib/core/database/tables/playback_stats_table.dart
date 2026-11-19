import 'package:drift/drift.dart';

// 4. PlaybackStats Table (Most played, recently played, play count)
class PlaybackStats extends Table {
  TextColumn get songId => text()();

  IntColumn get playCount => integer().withDefault(const Constant(1))();

  DateTimeColumn get lastPlayedAt => dateTime().nullable()();

  BoolColumn get isRecent => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {songId};
}
