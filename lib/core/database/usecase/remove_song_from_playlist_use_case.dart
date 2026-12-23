import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/database/api/database_repository.dart';

@lazySingleton
class RemoveSongFromPlaylistUseCase {
  final DatabaseRepository _repository;

  RemoveSongFromPlaylistUseCase(this._repository);

  Future<int> execute({
    required int playlistId,
    required String songId,
  }) {
    return _repository.removeSongFromPlaylist(
      playlistId: playlistId,
      songId: songId,
    );
  }
}
