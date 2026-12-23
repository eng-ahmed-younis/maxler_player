import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/database/api/database_repository.dart';
import 'package:maxler_player/core/database/app_database.dart';

@lazySingleton
class WatchFavoritesUseCase {
  final DatabaseRepository _repository;

  WatchFavoritesUseCase(this._repository);

  Stream<List<Favorite>> execute() {
    return _repository.watchFavorites();
  }
}
