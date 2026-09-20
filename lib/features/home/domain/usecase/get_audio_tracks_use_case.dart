import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_order.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_type.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/utils/default_values.dart';
import 'package:maxler_player/features/home/domain/repository/home_repository.dart';

@lazySingleton
class GetAudioTracksUseCase {
  final HomeRepository _repository;

  GetAudioTracksUseCase(this._repository);

  /// Executes fetching all local audio tracks.
  Future<List<LocalAudioTrack>> execute({
    AudioSortType sortType = DefaultValues.defaultAudioSortType,
    AudioSortOrder sortOrder = DefaultValues.defaultAudioSortOrder,
  }) {
    return _repository.getAudioTracks(
      sortType: sortType,
      sortOrder: sortOrder,
    );
  }

  /// Executes fetching audio tracks filtered by artist.
  Future<List<LocalAudioTrack>> byArtist(String artist) {
    return _repository.getAudioTracksByArtist(artist);
  }

  /// Executes fetching audio tracks filtered by album.
  Future<List<LocalAudioTrack>> byAlbum(String album) {
    return _repository.getAudioTracksByAlbum(album);
  }

  /// Clears in-memory media cache.
  void clearCache() {
    _repository.clearCache();
  }
}
