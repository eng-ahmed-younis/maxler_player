import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_order.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_type.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';
import 'package:maxler_player/core/utils/default_values.dart';
import 'package:maxler_player/features/home/data/datasource/home_local_datasource.dart';
import 'package:maxler_player/features/home/domain/repository/home_repository.dart';

@LazySingleton(as: HomeRepository)
class HomeRepositoryImpl implements HomeRepository {
  final HomeLocalDataSource _localDataSource;

  HomeRepositoryImpl(this._localDataSource);

  @override
  Future<List<LocalAudioTrack>> getAudioTracks({
    AudioSortType sortType = DefaultValues.defaultAudioSortType,
    AudioSortOrder sortOrder = DefaultValues.defaultAudioSortOrder,
  }) {
    return _localDataSource.getAudioTracks(sortType: sortType, sortOrder: sortOrder);
  }

  @override
  Stream<LocalVideoFile> scanVideos() => _localDataSource.scanVideos();

  @override
  Future<Map<String, LocalVideoFile>> findVideos(Set<String> identifiers) =>
      _localDataSource.findVideos(identifiers);

  @override
  Future<int> getVideoCount() => _localDataSource.getVideoCount();

  @override
  Future<List<LocalVideoFile>> getVideoFiles() {
    return _localDataSource.getVideoFiles();
  }

  @override
  Future<List<LocalAudioTrack>> getAudioTracksByArtist(String artist) {
    return _localDataSource.getAudioTracksByArtist(artist);
  }

  @override
  Future<List<LocalAudioTrack>> getAudioTracksByAlbum(String album) {
    return _localDataSource.getAudioTracksByAlbum(album);
  }

  @override
  Future<List<LocalAudioTrack>> searchAudio(String query) {
    return _localDataSource.searchAudio(query);
  }

  @override
  Future<List<LocalVideoFile>> searchVideo(String query) {
    return _localDataSource.searchVideo(query);
  }

  @override
  Future<List<LocalAudioTrack>> getRecentAudios({int limit = 10}) {
    return _localDataSource.getRecentAudios(limit: limit);
  }

  @override
  Future<List<LocalVideoFile>> getRecentVideos({int limit = 10}) {
    return _localDataSource.getRecentVideos(limit: limit);
  }

  @override
  Future<({int audioCount, int videoCount})> getMediaCounts() async {
    final audioCount = await _localDataSource.getAudioCount();
    final videoCount = await _localDataSource.getVideoCount();
    return (audioCount: audioCount, videoCount: videoCount);
  }

  @override
  Future<LocalVideoFile> renameVideo({
    required LocalVideoFile video,
    required String newName,
  }) {
    return _localDataSource.renameVideo(video: video, newName: newName);
  }

  @override
  Future<void> deleteVideo({required LocalVideoFile video}) {
    return _localDataSource.deleteVideo(video: video);
  }

  @override
  void clearCache() {
    _localDataSource.clearCache();
  }
}
