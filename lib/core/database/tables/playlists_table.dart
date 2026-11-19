import 'package:drift/drift.dart';

// 1. Playlists Table
class Playlists extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get name => text()();

  TextColumn get formatTag => text().withDefault(const Constant('LOCAL'))();

  DateTimeColumn get createdAt => dateTime().nullable()();
}
