import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/database/api/database_repository.dart';

@lazySingleton
class RecordPlayUseCase {
  final DatabaseRepository _repository;

  RecordPlayUseCase(this._repository);

  Future<void> execute({required String songId}) {
    return _repository.recordPlay(songId: songId);
  }
}
