import 'package:maxler_player/core/network/network.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/response/online_track_dto.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/model/online_track.dart';

extension OnlineTrackDtoMapper on OnlineTrackDto {
  OnlineTrack toDomain() {
    return OnlineTrack(
      id: id,
      title: title,
      artistName: artistName,
      artistId: artistId,
      artistHandle: artistHandle,
      genre: genre,
      durationMs: durationSec * 1000,
      artworkUrl: artworkUrl,
      description: description,
      playCount: playCount,
      favoriteCount: favoriteCount,
      streamUrl: '${ApiEndpoints.audiusBaseUrl}${ApiEndpoints.streamTrack(id)}?app_name=MaxlerPlayer',
    );
  }
}
