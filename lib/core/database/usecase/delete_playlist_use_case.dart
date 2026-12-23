import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/database/api/database_repository.dart';

@lazySingleton
class DeletePlaylistUseCase {
  final DatabaseRepository _repository;

  DeletePlaylistUseCase(this._repository);

  Future<int> execute(int playlistId) {
    return _repository.deletePlaylist(playlistId);
  }
}
