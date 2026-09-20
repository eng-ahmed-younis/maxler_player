import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/database/api/database_repository.dart';

@lazySingleton
class CreatePlaylistUseCase {
  final DatabaseRepository _repository;

  CreatePlaylistUseCase(this._repository);

  Future<int> execute({required String name, String formatTag = 'LOCAL'}) {
    return _repository.createPlaylist(name: name, formatTag: formatTag);
  }
}
