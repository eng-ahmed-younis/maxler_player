import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/database/api/database_repository.dart';
import 'package:maxler_player/core/database/app_database.dart';

@lazySingleton
class GetMostPlayedUseCase {
  final DatabaseRepository _repository;

  GetMostPlayedUseCase(this._repository);

  Future<List<PlaybackStat>> execute({int limit = 100}) {
    return _repository.getMostPlayed(limit: limit);
  }

  Stream<List<PlaybackStat>> watch({int limit = 100}) =>
      _repository.watchMostPlayed(limit: limit);
}
