import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/database/api/database_repository.dart';
import 'package:maxler_player/core/database/app_database.dart';

@lazySingleton
class GetAllPlaylistsUseCase {
  final DatabaseRepository _repository;

  GetAllPlaylistsUseCase(this._repository);

  Future<List<Playlist>> execute() {
    return _repository.getAllPlaylists();
  }
}
