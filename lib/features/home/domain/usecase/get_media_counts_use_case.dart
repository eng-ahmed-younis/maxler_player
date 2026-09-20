import 'package:injectable/injectable.dart';
import 'package:maxler_player/features/home/domain/repository/home_repository.dart';

@lazySingleton
class GetMediaCountsUseCase {
  final HomeRepository _repository;

  GetMediaCountsUseCase(this._repository);

  /// Executes fetching the total counts for audio tracks and video files.
  Future<({int audioCount, int videoCount})> execute() {
    return _repository.getMediaCounts();
  }
}
