import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/database/api/database_repository.dart';

@lazySingleton
class IsFavoriteUseCase {
  final DatabaseRepository _repository;

  IsFavoriteUseCase(this._repository);

  Future<bool> execute(String songId) {
    return _repository.isFavorite(songId);
  }
}
