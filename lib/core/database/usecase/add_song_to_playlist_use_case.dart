import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/database/api/database_repository.dart';

@lazySingleton
class AddSongToPlaylistUseCase {
  final DatabaseRepository _repository;

  AddSongToPlaylistUseCase(this._repository);

  Future<int> execute({
    required int playlistId,
    required String songId,
    required String title,
    String? artist,
    String? duration,
    String? path,
  }) {
    return _repository.addSongToPlaylist(
      playlistId: playlistId,
      songId: songId,
      title: title,
      artist: artist,
      duration: duration,
      path: path,
    );
  }
}
