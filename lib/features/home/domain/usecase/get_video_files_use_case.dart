import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';
import 'package:maxler_player/features/home/domain/repository/home_repository.dart';

@lazySingleton
class GetVideoFilesUseCase {
  final HomeRepository _repository;

  GetVideoFilesUseCase(this._repository);

  /// Executes fetching all local video files.
  Future<List<LocalVideoFile>> execute() {
    return _repository.getVideoFiles();
  }
}
