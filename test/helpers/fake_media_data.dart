import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';

/// Shared fake test data for reusable test objects across test files.
class FakeMediaData {
  static const List<LocalAudioTrack> mockAudioTracks = [
    LocalAudioTrack(
      id: 1,
      title: 'Song A',
      artist: 'Artist A',
      album: 'Album A',
      durationMs: 180000,
      path: '/path/song1.mp3',
      fileSize: 1024,
      fileFormat: 'mp3',
    ),
    LocalAudioTrack(
      id: 2,
      title: 'Song B',
      artist: 'Artist B',
      album: 'Album B',
      durationMs: 200000,
      path: '/path/song2.mp3',
      fileSize: 2048,
      fileFormat: 'mp3',
    ),
    LocalAudioTrack(
      id: 3,
      title: 'Song C',
      artist: 'Artist C',
      album: 'Album C',
      durationMs: 220000,
      path: '/path/song3.mp3',
      fileSize: 3072,
      fileFormat: 'flac',
    ),
    LocalAudioTrack(
      id: 4,
      title: 'Song D',
      artist: 'Artist D',
      album: 'Album D',
      durationMs: 240000,
      path: '/path/song4.mp3',
      fileSize: 4096,
      fileFormat: 'wav',
    ),
  ];

  static const List<LocalVideoFile> mockVideoFiles = [
    LocalVideoFile(
      id: '10',
      title: 'Test Video 1',
      path: '/path/test1.mp4',
      durationMs: 300000,
      fileSize: 1000,
      resolution: '1080p',
      mimeType: 'video/mp4',
    ),
    LocalVideoFile(
      id: '11',
      title: 'Test Video 2',
      path: '/path/test2.mp4',
      durationMs: 350000,
      fileSize: 2000,
      resolution: '720p',
      mimeType: 'video/mp4',
    ),
    LocalVideoFile(
      id: '12',
      title: 'Test Video 3',
      path: '/path/test3.mp4',
      durationMs: 400000,
      fileSize: 3000,
      resolution: '4K',
      mimeType: 'video/mkv',
    ),
    LocalVideoFile(
      id: '13',
      title: 'Test Video 4',
      path: '/path/test4.mp4',
      durationMs: 450000,
      fileSize: 4000,
      resolution: '1080p',
      mimeType: 'video/mp4',
    ),
  ];
}
