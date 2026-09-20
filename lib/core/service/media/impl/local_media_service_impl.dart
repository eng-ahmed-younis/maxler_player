import 'dart:io';
import 'package:injectable/injectable.dart';
import 'package:on_audio_query/on_audio_query.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:maxler_player/core/service/media/api/local_media_service.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';

@LazySingleton(as: LocalMediaService)
class LocalMediaServiceImpl implements LocalMediaService {
  final OnAudioQuery _audioQuery;

  LocalMediaServiceImpl(this._audioQuery);

  @override
  Future<List<LocalAudioTrack>> getAudioTracks() async {
    final tracksMap = <String, LocalAudioTrack>{};

    // 1. Try querying via OnAudioQuery
    try {
      final permission = await _audioQuery.permissionsStatus();
      if (!permission) {
        await _audioQuery.permissionsRequest();
      }

      final songs = await _audioQuery.querySongs(
        sortType: SongSortType.DATE_ADDED,
        orderType: OrderType.DESC_OR_GREATER,
        uriType: UriType.EXTERNAL,
        ignoreCase: true,
      );

      for (final song in songs) {
        tracksMap[song.data] = LocalAudioTrack(
          id: song.id,
          title: song.title.isNotEmpty ? song.title : 'Unknown Title',
          artist: song.artist != null && song.artist != '<unknown>'
              ? song.artist!
              : 'Unknown Artist',
          album: song.album != null && song.album != '<unknown>'
              ? song.album!
              : 'Unknown Album',
          durationMs: song.duration ?? 0,
          path: song.data,
          fileSize: song.size,
          fileFormat: song.fileExtension.isNotEmpty ? song.fileExtension : 'mp3',
          albumArtUri: song.uri,
        );
      }
    } catch (_) {}

    // 2. Direct filesystem directory scan for audio files (FLAC, MP3, WAV, DSD, AAC, M4A, OGG)
    try {
      final searchPaths = [
        '/storage/emulated/0/Music',
        '/storage/emulated/0/Download',
        '/storage/emulated/0/Downloads',
        '/storage/emulated/0/Podcasts',
        '/storage/emulated/0/Audiobooks',
      ];

      for (final basePath in searchPaths) {
        final dir = Directory(basePath);
        if (await dir.exists()) {
          await for (final entity
              in dir.list(recursive: true, followLinks: false)) {
            if (entity is File) {
              final path = entity.path.toLowerCase();
              if (path.endsWith('.flac') ||
                  path.endsWith('.mp3') ||
                  path.endsWith('.wav') ||
                  path.endsWith('.aac') ||
                  path.endsWith('.m4a') ||
                  path.endsWith('.ogg') ||
                  path.endsWith('.dsd') ||
                  path.endsWith('.ape')) {
                if (!tracksMap.containsKey(entity.path)) {
                  final file = entity;
                  final size = await file.length();
                  final name = file.uri.pathSegments.last;
                  final title = name.substring(0, name.lastIndexOf('.'))
                      .replaceAll('_', ' ');

                  tracksMap[entity.path] = LocalAudioTrack(
                    id: entity.path.hashCode,
                    title: title.isNotEmpty ? title : 'Local Track',
                    artist: 'Local Artist',
                    album: 'Local Storage',
                    durationMs: 180000,
                    path: entity.path,
                    fileSize: size,
                    fileFormat: name.split('.').last,
                  );
                }
              }
            }
          }
        }
      }
    } catch (_) {}

    return tracksMap.values.toList();
  }

  @override
  Future<List<LocalVideoFile>> getVideoFiles() async {
    final videosMap = <String, LocalVideoFile>{};

    // 1. Try querying via PhotoManager
    try {
      final state = await PhotoManager.requestPermissionExtend();
      if (state.hasAccess) {
        final albumList = await PhotoManager.getAssetPathList(
          type: RequestType.video,
          hasAll: true,
        );

        for (final album in albumList) {
          final videoAssets = await album.getAssetListPaged(
            page: 0,
            size: 200,
          );

          for (final asset in videoAssets) {
            final file = await asset.file;
            if (file != null) {
              final thumbnailBytes = await asset.thumbnailData;
              final fileSize = await file.length();
              final path = file.path;

              videosMap[path] = LocalVideoFile(
                id: asset.id,
                title: asset.title ?? 'Video_${asset.id}.mp4',
                durationMs: asset.duration * 1000,
                path: path,
                fileSize: fileSize,
                resolution: '${asset.width}x${asset.height}',
                mimeType: asset.mimeType ?? 'video/mp4',
                tags: ['Local', '${asset.width}p'],
                thumbnailBytes: thumbnailBytes,
              );
            }
          }
        }
      }
    } catch (_) {}

    // 2. Direct filesystem directory scan for video files (MP4, MKV, AVI, MOV, WEBM)
    try {
      final searchPaths = [
        '/storage/emulated/0/Download',
        '/storage/emulated/0/Downloads',
        '/storage/emulated/0/Movies',
        '/storage/emulated/0/DCIM',
        '/storage/emulated/0/Video',
        '/storage/emulated/0/Videos',
      ];

      for (final basePath in searchPaths) {
        final dir = Directory(basePath);
        if (await dir.exists()) {
          await for (final entity
              in dir.list(recursive: true, followLinks: false)) {
            if (entity is File) {
              final path = entity.path.toLowerCase();
              if (path.endsWith('.mp4') ||
                  path.endsWith('.mkv') ||
                  path.endsWith('.avi') ||
                  path.endsWith('.mov') ||
                  path.endsWith('.webm') ||
                  path.endsWith('.3gp')) {
                if (!videosMap.containsKey(entity.path)) {
                  final file = entity;
                  final size = await file.length();
                  final name = file.uri.pathSegments.last;

                  videosMap[entity.path] = LocalVideoFile(
                    id: entity.path.hashCode.toString(),
                    title: name,
                    durationMs: 300000, // estimated 5 mins
                    path: entity.path,
                    fileSize: size,
                    resolution: '1080p',
                    mimeType: 'video/${name.split('.').last}',
                    tags: ['Local', name.split('.').last.toUpperCase()],
                  );
                }
              }
            }
          }
        }
      }
    } catch (_) {}

    return videosMap.values.toList();
  }

  @override
  Future<List<LocalAudioTrack>> getAudioTracksByArtist(String artist) async {
    final all = await getAudioTracks();
    return all.where((track) {
      return track.artist.toLowerCase().contains(artist.toLowerCase());
    }).toList();
  }

  @override
  Future<List<LocalAudioTrack>> getAudioTracksByAlbum(String album) async {
    final all = await getAudioTracks();
    return all.where((track) {
      return track.album.toLowerCase().contains(album.toLowerCase());
    }).toList();
  }

  @override
  Future<List<LocalAudioTrack>> searchAudio(String query) async {
    final all = await getAudioTracks();
    if (query.trim().isEmpty) return all;
    final lowercaseQuery = query.toLowerCase();
    return all.where((track) {
      return track.title.toLowerCase().contains(lowercaseQuery) ||
          track.artist.toLowerCase().contains(lowercaseQuery) ||
          track.album.toLowerCase().contains(lowercaseQuery);
    }).toList();
  }

  @override
  Future<List<LocalVideoFile>> searchVideo(String query) async {
    final all = await getVideoFiles();
    if (query.trim().isEmpty) return all;
    final lowercaseQuery = query.toLowerCase();
    return all.where((video) {
      return video.title.toLowerCase().contains(lowercaseQuery) ||
          video.path.toLowerCase().contains(lowercaseQuery);
    }).toList();
  }

  @override
  Future<List<LocalAudioTrack>> getRecentAudios({int limit = 10}) async {
    final all = await getAudioTracks();
    return all.take(limit).toList();
  }

  @override
  Future<List<LocalVideoFile>> getRecentVideos({int limit = 10}) async {
    final all = await getVideoFiles();
    return all.take(limit).toList();
  }

  @override
  Future<int> getAudioCount() async {
    final all = await getAudioTracks();
    return all.length;
  }

  @override
  Future<int> getVideoCount() async {
    final all = await getVideoFiles();
    return all.length;
  }
}
