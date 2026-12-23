import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/database/api/database_repository.dart';

@lazySingleton
class ClearHistoryUseCase {
  final DatabaseRepository _repository;

  ClearHistoryUseCase(this._repository);

  Future<void> execute() {
    return _repository.clearHistory();
  }
}
