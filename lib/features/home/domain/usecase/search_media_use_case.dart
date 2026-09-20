import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';
import 'package:maxler_player/features/home/domain/repository/home_repository.dart';

class SearchMediaResult {
  final List<LocalAudioTrack> audioTracks;
  final List<LocalVideoFile> videoFiles;

  const SearchMediaResult({
    required this.audioTracks,
    required this.videoFiles,
  });

  bool get isEmpty => audioTracks.isEmpty && videoFiles.isEmpty;
  bool get isNotEmpty => !isEmpty;
}

@lazySingleton
class SearchMediaUseCase {
  final HomeRepository _repository;

  SearchMediaUseCase(this._repository);

  /// Executes searching both audio tracks and video files simultaneously.
  Future<SearchMediaResult> execute(String query) async {
    final audioFuture = _repository.searchAudio(query);
    final videoFuture = _repository.searchVideo(query);

    final results = await Future.wait([audioFuture, videoFuture]);

    return SearchMediaResult(
      audioTracks: results[0] as List<LocalAudioTrack>,
      videoFiles: results[1] as List<LocalVideoFile>,
    );
  }

  /// Executes searching audio tracks only.
  Future<List<LocalAudioTrack>> searchAudioOnly(String query) {
    return _repository.searchAudio(query);
  }

  /// Executes searching video files only.
  Future<List<LocalVideoFile>> searchVideoOnly(String query) {
    return _repository.searchVideo(query);
  }
}
