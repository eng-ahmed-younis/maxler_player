import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/features/home/domain/repository/home_repository.dart';

@lazySingleton
class GetAudioTracksUseCase {
  final HomeRepository _repository;

  GetAudioTracksUseCase(this._repository);

  /// Executes fetching all local audio tracks.
  Future<List<LocalAudioTrack>> execute() {
    return _repository.getAudioTracks();
  }

  /// Executes fetching audio tracks filtered by artist.
  Future<List<LocalAudioTrack>> byArtist(String artist) {
    return _repository.getAudioTracksByArtist(artist);
  }

  /// Executes fetching audio tracks filtered by album.
  Future<List<LocalAudioTrack>> byAlbum(String album) {
    return _repository.getAudioTracksByAlbum(album);
  }
}
