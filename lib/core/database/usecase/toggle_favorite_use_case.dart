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
  }) {
    return _repository.toggleFavorite(
      songId: songId,
      title: title,
      artist: artist,
    );
  }
}
