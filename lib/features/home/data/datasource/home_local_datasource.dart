import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_order.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_type.dart';
import 'package:maxler_player/core/service/media/api/local_audio_service.dart';
import 'package:maxler_player/core/service/media/api/local_video_service.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';
import 'package:maxler_player/core/utils/default_values.dart';

abstract class HomeLocalDataSource {
  Future<List<LocalAudioTrack>> getAudioTracks({
    AudioSortType sortType = DefaultValues.defaultAudioSortType,
    AudioSortOrder sortOrder = DefaultValues.defaultAudioSortOrder,
  });
  Future<List<LocalVideoFile>> getVideoFiles();
  Stream<LocalVideoFile> scanVideos();
  Future<Map<String, LocalVideoFile>> findVideos(Set<String> identifiers);
  Future<List<LocalAudioTrack>> getAudioTracksByArtist(String artist);
  Future<List<LocalAudioTrack>> getAudioTracksByAlbum(String album);
  Future<List<LocalAudioTrack>> searchAudio(String query);
  Future<List<LocalVideoFile>> searchVideo(String query);
  Future<List<LocalAudioTrack>> getRecentAudios({int limit = 10});
  Future<List<LocalVideoFile>> getRecentVideos({int limit = 10});
  Future<int> getAudioCount();
  Future<int> getVideoCount();
  Future<LocalVideoFile> renameVideo({
    required LocalVideoFile video,
    required String newName,
  });
  Future<void> deleteVideo({required LocalVideoFile video});
  void clearCache();
}

@LazySingleton(as: HomeLocalDataSource)
class HomeLocalDataSourceImpl implements HomeLocalDataSource {
  final LocalAudioService _audioService;
  final LocalVideoService _videoService;

  HomeLocalDataSourceImpl(this._audioService, this._videoService);

  @override
  Future<List<LocalAudioTrack>> getAudioTracks({
    AudioSortType sortType = DefaultValues.defaultAudioSortType,
    AudioSortOrder sortOrder = DefaultValues.defaultAudioSortOrder,
  }) {
    return _audioService.getAudioTracks(
      sortType: sortType,
      sortOrder: sortOrder,
    );
  }

  @override
  Stream<LocalVideoFile> scanVideos() => _videoService.scanVideos();

  @override
  Future<Map<String, LocalVideoFile>> findVideos(Set<String> identifiers) =>
      _videoService.findVideos(identifiers);

  @override
  Future<List<LocalVideoFile>> getVideoFiles() {
    return _videoService.getVideoFiles();
  }

  @override
  Future<List<LocalAudioTrack>> getAudioTracksByArtist(String artist) {
    return _audioService.getAudioTracksByArtist(artist);
  }

  @override
  Future<List<LocalAudioTrack>> getAudioTracksByAlbum(String album) {
    return _audioService.getAudioTracksByAlbum(album);
  }

  @override
  Future<List<LocalAudioTrack>> searchAudio(String query) {
    return _audioService.searchAudio(query);
  }

  @override
  Future<List<LocalVideoFile>> searchVideo(String query) {
    return _videoService.searchVideo(query);
  }

  @override
  Future<List<LocalAudioTrack>> getRecentAudios({int limit = 10}) {
    return _audioService.getRecentAudios(limit: limit);
  }

  @override
  Future<List<LocalVideoFile>> getRecentVideos({int limit = 10}) {
    return _videoService.getRecentVideos(limit: limit);
  }

  @override
  Future<int> getAudioCount() {
    return _audioService.getAudioCount();
  }

  @override
  Future<int> getVideoCount() {
    return _videoService.getVideoCount();
  }

  @override
  Future<LocalVideoFile> renameVideo({
    required LocalVideoFile video,
    required String newName,
  }) {
    return _videoService.renameVideo(video: video, newName: newName);
  }

  @override
  Future<void> deleteVideo({required LocalVideoFile video}) {
    return _videoService.deleteVideo(video: video);
  }

  @override
  void clearCache() {
    _audioService.clearCache();
    _videoService.clearCache();
  }
}
