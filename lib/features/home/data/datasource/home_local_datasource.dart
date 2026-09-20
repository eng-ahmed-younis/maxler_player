import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/service/media/api/local_media_service.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';

abstract class HomeLocalDataSource {
  Future<List<LocalAudioTrack>> getAudioTracks();
  Future<List<LocalVideoFile>> getVideoFiles();
  Future<List<LocalAudioTrack>> getAudioTracksByArtist(String artist);
  Future<List<LocalAudioTrack>> getAudioTracksByAlbum(String album);
  Future<List<LocalAudioTrack>> searchAudio(String query);
  Future<List<LocalVideoFile>> searchVideo(String query);
  Future<List<LocalAudioTrack>> getRecentAudios({int limit = 10});
  Future<List<LocalVideoFile>> getRecentVideos({int limit = 10});
  Future<int> getAudioCount();
  Future<int> getVideoCount();
}

@LazySingleton(as: HomeLocalDataSource)
class HomeLocalDataSourceImpl implements HomeLocalDataSource {
  final LocalMediaService _localMediaService;

  HomeLocalDataSourceImpl(this._localMediaService);

  @override
  Future<List<LocalAudioTrack>> getAudioTracks() {
    return _localMediaService.getAudioTracks();
  }

  @override
  Future<List<LocalVideoFile>> getVideoFiles() {
    return _localMediaService.getVideoFiles();
  }

  @override
  Future<List<LocalAudioTrack>> getAudioTracksByArtist(String artist) {
    return _localMediaService.getAudioTracksByArtist(artist);
  }

  @override
  Future<List<LocalAudioTrack>> getAudioTracksByAlbum(String album) {
    return _localMediaService.getAudioTracksByAlbum(album);
  }

  @override
  Future<List<LocalAudioTrack>> searchAudio(String query) {
    return _localMediaService.searchAudio(query);
  }

  @override
  Future<List<LocalVideoFile>> searchVideo(String query) {
    return _localMediaService.searchVideo(query);
  }

  @override
  Future<List<LocalAudioTrack>> getRecentAudios({int limit = 10}) {
    return _localMediaService.getRecentAudios(limit: limit);
  }

  @override
  Future<List<LocalVideoFile>> getRecentVideos({int limit = 10}) {
    return _localMediaService.getRecentVideos(limit: limit);
  }

  @override
  Future<int> getAudioCount() {
    return _localMediaService.getAudioCount();
  }

  @override
  Future<int> getVideoCount() {
    return _localMediaService.getVideoCount();
  }
}
