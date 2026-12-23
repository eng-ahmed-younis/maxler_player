import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/database/api/database_repository.dart';

@lazySingleton
class ToggleFavoriteUseCase {
  final DatabaseRepository _repository;

  ToggleFavoriteUseCase(this._repository);

  Future<void> execute({
    required String songId,
    required String title,
    String? artist,
    String? album,
    String? path,
    int? durationMs,
    String? albumArtUri,
  }) {
    return _repository.toggleFavorite(
      songId: songId,
      title: title,
      artist: artist,
      album: album,
      path: path,
      durationMs: durationMs,
      albumArtUri: albumArtUri,
    );
  }
}
