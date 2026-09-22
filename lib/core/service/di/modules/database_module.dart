import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/database/app_database.dart';

@module
abstract class DatabaseModule {
  @lazySingleton
  AppDatabase get appDatabase => AppDatabase();
}
