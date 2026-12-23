import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/database/api/database_repository.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/utils/default_values.dart';
import 'package:maxler_player/features/home/domain/usecase/get_audio_tracks_use_case.dart';

@lazySingleton
class GetFavoriteTracksUseCase {
  final DatabaseRepository _repository;
  final GetAudioTracksUseCase _getAudioTracksUseCase;

  GetFavoriteTracksUseCase(
    this._repository,
    this._getAudioTracksUseCase,
  );

  Future<List<LocalAudioTrack>> execute() async {
    final allTracks = await _getAudioTracksUseCase.execute();
    final favoritesList = await _repository.watchFavorites().first;

    final allTracksMap = <String, LocalAudioTrack>{
      DefaultValues.defaultQuranTrack.id.toString(): DefaultValues.defaultQuranTrack,
    };
    for (final t in allTracks) {
      allTracksMap[t.id.toString()] = t;
    }

    return favoritesList.map((f) {
      if (allTracksMap.containsKey(f.songId)) {
        return allTracksMap[f.songId]!;
      }
      return LocalAudioTrack(
        id: int.tryParse(f.songId) ?? f.songId.hashCode,
        title: f.title,
        artist: f.artist ?? 'Favorites Vault',
        album: f.album ?? 'Favorites',
        durationMs: f.durationMs ?? 180000,
        path: f.path ?? f.songId,
        fileSize: 0,
        fileFormat: 'mp3',
        albumArtUri: f.albumArtUri,
      );
    }).toList();
  }
}
