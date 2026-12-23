import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/database/api/database_repository.dart';
import 'package:maxler_player/core/database/app_database.dart';

@lazySingleton
class WatchPlaylistSongsUseCase {
  final DatabaseRepository _repository;

  WatchPlaylistSongsUseCase(this._repository);

  Stream<List<PlaylistSong>> execute(int playlistId) {
    return _repository.watchSongsForPlaylist(playlistId);
  }
}
