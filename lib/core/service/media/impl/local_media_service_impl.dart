import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:get_thumbnail_video/index.dart';
import 'package:get_thumbnail_video/video_thumbnail.dart';
import 'package:injectable/injectable.dart';
import 'package:on_audio_query/on_audio_query.dart';
import 'package:permission_handler/permission_handler.dart' as ph;
import 'package:photo_manager/photo_manager.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_order.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_type.dart';
import 'package:maxler_player/core/service/media/api/local_media_service.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';
import 'package:maxler_player/core/utils/default_values.dart';

@LazySingleton(as: LocalMediaService)
class LocalMediaServiceImpl implements LocalMediaService {


  // Native platform plugin from 'on_audio_query' package used to query local audio files (MediaStore on Android).
  // and native iOS MPMediaQuery / MediaPlayer (not built into core SDK).
  final OnAudioQuery _audioQuery;

  // In-memory cache for scanned audio tracks to avoid repeated disk scans.
  List<LocalAudioTrack>? _cachedAudioTracks;

  // In-memory cache for scanned video files and their generated thumbnail image bytes.
  List<LocalVideoFile>? _cachedVideoFiles;

  // Active query Future used for request deduplication when multiple callers trigger media scans concurrently.
  Future<List<SongModel>>? _ongoingQuerySongsFuture;

  static const List<String> _coverWallpapers = [
    'https://images.unsplash.com/photo-1503899036084-c55cdd92da26?q=80&w=800&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?q=80&w=800&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?q=80&w=800&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1536440136628-849c177e76a1?q=80&w=800&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1478720568477-152d9b164e26?q=80&w=800&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c?q=80&w=800&auto=format&fit=crop',
  ];

  LocalMediaServiceImpl(this._audioQuery);

  SongSortType _mapSortType(AudioSortType sortType) {
    switch (sortType) {
      case AudioSortType.dateAdded:
        return SongSortType.DATE_ADDED;
      case AudioSortType.title:
        return SongSortType.TITLE;
      case AudioSortType.artist:
        return SongSortType.ARTIST;
      case AudioSortType.album:
        return SongSortType.ALBUM;
      case AudioSortType.duration:
        return SongSortType.DURATION;
      case AudioSortType.fileSize:
        return SongSortType.SIZE;
    }
  }

  OrderType _mapSortOrder(AudioSortOrder sortOrder) {
    return sortOrder == AudioSortOrder.ascending
        ? OrderType.ASC_OR_SMALLER
        : OrderType.DESC_OR_GREATER;
  }

  @override
  void clearCache() {
    _cachedAudioTracks = null;
    _cachedVideoFiles = null;
  }

  Future<Uint8List?> _generateRealVideoThumbnail(String videoPath) async {
    try {
      if (videoPath.startsWith('http://') || videoPath.startsWith('https://')) {
        return null;
      }
      final uint8list = await VideoThumbnail.thumbnailData(
        video: videoPath,
        imageFormat: ImageFormat.JPEG,
        maxWidth: 600,
        quality: 75,
      );
      return uint8list;
    } catch (_) {
      return null;
    }
  }

  Future<List<SongModel>> _querySongsSafely({
    required AudioSortType sortType,
    required AudioSortOrder sortOrder,
  }) async {
    if (_ongoingQuerySongsFuture != null) {
      return _ongoingQuerySongsFuture!;
    }

    _ongoingQuerySongsFuture = () async {
      try {
        final hasPermission = await _audioQuery.permissionsStatus();
        if (!hasPermission) {
          final granted = await _audioQuery.permissionsRequest();
          if (!granted) return <SongModel>[];
        }

        return await _audioQuery.querySongs(
          sortType: _mapSortType(sortType),
          orderType: _mapSortOrder(sortOrder),
          uriType: UriType.EXTERNAL,
          ignoreCase: true,
        );
      } catch (e) {
        debugPrint('Error querying songs via OnAudioQuery: $e');
        return <SongModel>[];
      }
    }();

    try {
      return await _ongoingQuerySongsFuture!;
    } finally {
      _ongoingQuerySongsFuture = null;
    }
  }

  @override
  Future<List<LocalAudioTrack>> getAudioTracks({
    AudioSortType sortType = DefaultValues.defaultAudioSortType,
    AudioSortOrder sortOrder = DefaultValues.defaultAudioSortOrder,
  }) async {
    if (_cachedAudioTracks != null && _cachedAudioTracks!.isNotEmpty) {
      return compute(_sortAudioTracksInIsolate, (
        tracks: _cachedAudioTracks!,
        sortType: sortType,
        sortOrder: sortOrder,
      ));
    }

    final tracksMap = <String, LocalAudioTrack>{};

    // 1. Query via OnAudioQuery
    try {
      final songs = await _querySongsSafely(
        sortType: sortType,
        sortOrder: sortOrder,
      );

      for (final song in songs) {
        if (song.data.isNotEmpty) {
          final resolvedPath = song.uri ?? song.data;
          tracksMap[resolvedPath] = LocalAudioTrack(
            id: song.id,
            title: song.title.isNotEmpty ? song.title : 'Unknown Title',
            artist: song.artist != null && song.artist != '<unknown>'
                ? song.artist!
                : 'Unknown Artist',
            album: song.album != null && song.album != '<unknown>'
                ? song.album!
                : 'Unknown Album',
            durationMs: song.duration ?? 0,
            path: resolvedPath,
            fileSize: song.size,
            fileFormat:
                song.fileExtension.isNotEmpty ? song.fileExtension : 'mp3',
            albumArtUri: song.uri,
          );
        }
      }
    } catch (_) {}

    // 2. Direct filesystem directory scan (recursive search through audio folders)
    if (tracksMap.isEmpty) {
      try {
        final searchPaths = [
          '/storage/emulated/0/Music',
          '/storage/emulated/0/Download',
          '/storage/emulated/0/Downloads',
          '/storage/emulated/0/Podcasts',
          '/storage/emulated/0/Audio',
          '/storage/emulated/0/DCIM',
        ];

        final scanFutures = searchPaths.map((basePath) async {
          final dir = Directory(basePath);
          if (await dir.exists()) {
            try {
              await for (final entity in dir.list(recursive: true, followLinks: false)) {
                if (entity is File) {
                  final path = entity.path.toLowerCase();
                  if (path.endsWith('.flac') ||
                      path.endsWith('.mp3') ||
                      path.endsWith('.wav') ||
                      path.endsWith('.aac') ||
                      path.endsWith('.m4a') ||
                      path.endsWith('.ogg') ||
                      path.endsWith('.opus') ||
                      path.endsWith('.dsd')) {
                    if (!tracksMap.containsKey(entity.path)) {
                      final name = entity.uri.pathSegments.last;
                      final title = name.contains('.')
                          ? name.substring(0, name.lastIndexOf('.')).replaceAll('_', ' ')
                          : name;

                      tracksMap[entity.path] = LocalAudioTrack(
                        id: entity.path.hashCode,
                        title: title.isNotEmpty ? title : 'Local Track',
                        artist: 'Local Storage',
                        album: entity.parent.uri.pathSegments.isNotEmpty
                            ? entity.parent.uri.pathSegments
                                .where((s) => s.isNotEmpty)
                                .last
                            : 'Local Storage',
                        durationMs: 180000,
                        path: entity.path,
                        fileSize: await entity.length(),
                        fileFormat: name.split('.').last,
                      );
                    }
                  }
                }
              }
            } catch (_) {}
          }
        });

        await Future.wait(scanFutures);
      } catch (_) {}
    }

    final list = tracksMap.values.toList();
    if (list.isEmpty) {
      return [];
    }

    final sortedList = await compute(_sortAudioTracksInIsolate, (
      tracks: list,
      sortType: sortType,
      sortOrder: sortOrder,
    ));

    _cachedAudioTracks = sortedList;
    return sortedList;
  }

  @override
  Future<List<LocalVideoFile>> getVideoFiles() async {
    if (_cachedVideoFiles != null && _cachedVideoFiles!.isNotEmpty) {
      return _cachedVideoFiles!;
    }

    final videosMap = <String, LocalVideoFile>{};

    // 1. Query via PhotoManager with native frame extraction
    try {
      await ph.Permission.videos.request();
      await ph.Permission.storage.request();

      final state = await PhotoManager.requestPermissionExtend();
      if (state.hasAccess || state == PermissionState.authorized || state == PermissionState.limited) {
        final albumList = await PhotoManager.getAssetPathList(
          type: RequestType.video,
          hasAll: true,
        );

        if (albumList.isNotEmpty) {
          final recentAlbum = albumList.first;
          final videoAssets = await recentAlbum.getAssetListPaged(
            page: 0,
            size: 200,
          );

          int coverIndex = 0;
          for (final asset in videoAssets) {
            final file = await asset.file;
            final path = file?.path;
            if (path != null && path.isNotEmpty) {
              final titleName = asset.title ?? 'Video_${asset.id}.mp4';

              Uint8List? thumbBytes = await asset.thumbnailDataWithOption(
                const ThumbnailOption(size: ThumbnailSize(600, 400)),
              );
              thumbBytes ??= await _generateRealVideoThumbnail(path);

              final wallpaperUrl =
                  _coverWallpapers[coverIndex % _coverWallpapers.length];
              coverIndex++;

              final minDim = asset.width < asset.height ? asset.width : asset.height;
              final maxDim = asset.width > asset.height ? asset.width : asset.height;
              final resTag = minDim > 0 ? '${minDim}p' : '1080p';

              videosMap[path] = LocalVideoFile(
                id: asset.id,
                title: titleName,
                durationMs: asset.duration * 1000,
                path: path,
                fileSize: file != null ? await file.length() : 20000000,
                resolution: '${maxDim}x$minDim',
                mimeType: asset.mimeType ?? 'video/mp4',
                tags: ['Local', resTag],
                thumbnailBytes: thumbBytes,
                thumbnailUrl: wallpaperUrl,
              );
            }
          }
        }
      }
    } catch (_) {}

    // 2. Direct directory scan with native video thumbnail frame generation
    if (videosMap.isEmpty) {
      try {
        final searchPaths = [
          '/storage/emulated/0/Download',
          '/storage/emulated/0/Downloads',
          '/storage/emulated/0/Movies',
          '/storage/emulated/0/DCIM',
          '/storage/emulated/0/Videos',
        ];

        int coverIndex = 0;
        final scanFutures = searchPaths.map((basePath) async {
          final dir = Directory(basePath);
          if (await dir.exists()) {
            try {
              await for (final entity in dir.list(recursive: true, followLinks: false)) {
                if (entity is File) {
                  final path = entity.path.toLowerCase();
                  if (path.endsWith('.mp4') ||
                      path.endsWith('.mkv') ||
                      path.endsWith('.avi') ||
                      path.endsWith('.mov') ||
                      path.endsWith('.webm') ||
                      path.endsWith('.3gp')) {
                    if (!videosMap.containsKey(entity.path)) {
                      final name = entity.uri.pathSegments.last;
                      final realThumbBytes =
                          await _generateRealVideoThumbnail(entity.path);
                      final wallpaperUrl =
                          _coverWallpapers[coverIndex % _coverWallpapers.length];
                      coverIndex++;

                      videosMap[entity.path] = LocalVideoFile(
                        id: entity.path.hashCode.toString(),
                        title: name,
                        durationMs: 300000,
                        path: entity.path,
                        fileSize: await entity.length(),
                        resolution: '1080p',
                        mimeType: 'video/${name.split('.').last}',
                        tags: ['Local', name.split('.').last.toUpperCase()],
                        thumbnailBytes: realThumbBytes,
                        thumbnailUrl: wallpaperUrl,
                      );
                    }
                  }
                }
              }
            } catch (_) {}
          }
        });

        await Future.wait(scanFutures);
      } catch (_) {}
    }

    final list = videosMap.values.toList();
    if (list.isEmpty) {
      return [];
    }

    _cachedVideoFiles = list;
    return list;
  }

  @override
  Future<List<LocalAudioTrack>> getAudioTracksByArtist(String artist) async {
    final all = _cachedAudioTracks ?? await getAudioTracks();
    return all.where((track) {
      return track.artist.toLowerCase().contains(artist.toLowerCase());
    }).toList();
  }

  @override
  Future<List<LocalAudioTrack>> getAudioTracksByAlbum(String album) async {
    final all = _cachedAudioTracks ?? await getAudioTracks();
    return all.where((track) {
      return track.album.toLowerCase().contains(album.toLowerCase());
    }).toList();
  }

  @override
  Future<List<LocalAudioTrack>> searchAudio(String query) async {
    final all = _cachedAudioTracks ?? await getAudioTracks();
    if (query.trim().isEmpty) return all;
    final lowercaseQuery = query.toLowerCase();
    return all.where((track) {
      return track.title.toLowerCase().contains(lowercaseQuery) ||
          track.artist.toLowerCase().contains(lowercaseQuery) ||
          track.album.toLowerCase().contains(lowercaseQuery) ||
          track.fileFormat.toLowerCase().contains(lowercaseQuery);
    }).toList();
  }

  @override
  Future<List<LocalVideoFile>> searchVideo(String query) async {
    final all = _cachedVideoFiles ?? await getVideoFiles();
    if (query.trim().isEmpty) return all;
    final lowercaseQuery = query.toLowerCase();
    return all.where((video) {
      return video.title.toLowerCase().contains(lowercaseQuery) ||
          video.path.toLowerCase().contains(lowercaseQuery) ||
          video.mimeType.toLowerCase().contains(lowercaseQuery);
    }).toList();
  }

  @override
  Future<List<LocalAudioTrack>> getRecentAudios({int limit = 10}) async {
    final all = _cachedAudioTracks ?? await getAudioTracks();
    return all.take(limit).toList();
  }

  @override
  Future<List<LocalVideoFile>> getRecentVideos({int limit = 10}) async {
    final all = _cachedVideoFiles ?? await getVideoFiles();
    return all.take(limit).toList();
  }

  @override
  Future<int> getAudioCount() async {
    final all = _cachedAudioTracks ?? await getAudioTracks();
    return all.length;
  }

  @override
  Future<int> getVideoCount() async {
    final all = _cachedVideoFiles ?? await getVideoFiles();
    return all.length;
  }

  @override
  Future<LocalVideoFile> renameVideo({
    required LocalVideoFile video,
    required String newName,
  }) async {
    final oldPath = video.path;
    String newPath = oldPath;

    // 1. Perform physical file rename if file exists locally
    if (!oldPath.startsWith('http://') && !oldPath.startsWith('https://')) {
      final oldFile = File(oldPath);
      if (await oldFile.exists()) {
        final lastSlash = oldPath.lastIndexOf('/');
        final dir = lastSlash != -1 ? oldPath.substring(0, lastSlash) : '';
        final lastDot = oldPath.lastIndexOf('.');
        final ext = (lastDot != -1 && lastDot > lastSlash)
            ? oldPath.substring(lastDot)
            : '';

        String targetName = newName;
        if (ext.isNotEmpty &&
            !newName.toLowerCase().endsWith(ext.toLowerCase())) {
          targetName = '$newName$ext';
        }

        final targetPath =
            dir.isNotEmpty ? '$dir/$targetName' : targetName;

        if (targetPath != oldPath) {
          try {
            await oldFile.rename(targetPath);
            newPath = targetPath;
          } catch (_) {
            try {
              await oldFile.copy(targetPath);
              await oldFile.delete();
              newPath = targetPath;
            } catch (_) {
              // If file ops fail, keep original path
            }
          }
        }
      }

      // Notify Android MediaScanner about the old and new files
      try {
        await _audioQuery.scanMedia(oldPath);
        if (newPath != oldPath) {
          await _audioQuery.scanMedia(newPath);
        }
      } catch (_) {}
    }

    final updatedVideo = LocalVideoFile(
      id: video.id,
      title: newName,
      durationMs: video.durationMs,
      path: newPath,
      fileSize: video.fileSize,
      resolution: video.resolution,
      mimeType: video.mimeType,
      tags: video.tags,
      thumbnailBytes: video.thumbnailBytes,
      thumbnailUrl: video.thumbnailUrl,
    );

    // 2. Update _cachedVideoFiles IN-PLACE and purge non-existent local files
    if (_cachedVideoFiles != null) {
      _cachedVideoFiles!.removeWhere((v) =>
          !v.path.startsWith('http://') &&
          !v.path.startsWith('https://') &&
          v.path != newPath &&
          !File(v.path).existsSync());

      final index = _cachedVideoFiles!.indexWhere(
          (v) => v.id == video.id || v.path == video.path || v.path == oldPath);
      if (index != -1) {
        _cachedVideoFiles![index] = updatedVideo;
      } else {
        _cachedVideoFiles!.add(updatedVideo);
      }
    }

    return updatedVideo;
  }

  @override
  Future<void> deleteVideo({required LocalVideoFile video}) async {
    final path = video.path;

    if (!path.startsWith('http://') && !path.startsWith('https://')) {
      try {
        final file = File(path);
        if (await file.exists()) {
          await file.delete();
        }
      } catch (_) {}

      try {
        await _audioQuery.scanMedia(path);
      } catch (_) {}
    }

    if (_cachedVideoFiles != null) {
      _cachedVideoFiles!.removeWhere(
          (v) => v.id == video.id || v.path == video.path);
    }
  }
}

/// Helper function to sort audio tracks off the main thread in a background Isolate
List<LocalAudioTrack> _sortAudioTracksInIsolate(({
  List<LocalAudioTrack> tracks,
  AudioSortType sortType,
  AudioSortOrder sortOrder,
}) params) {
  final list = List<LocalAudioTrack>.from(params.tracks);
  list.sort((a, b) {
    int cmp = 0;
    switch (params.sortType) {
      case AudioSortType.title:
        cmp = a.title.compareTo(b.title);
        break;
      case AudioSortType.artist:
        cmp = a.artist.compareTo(b.artist);
        break;
      case AudioSortType.album:
        cmp = a.album.compareTo(b.album);
        break;
      case AudioSortType.duration:
        cmp = a.durationMs.compareTo(b.durationMs);
        break;
      case AudioSortType.fileSize:
        cmp = a.fileSize.compareTo(b.fileSize);
        break;
      case AudioSortType.dateAdded:
        cmp = 0;
        break;
    }
    return params.sortOrder == AudioSortOrder.ascending ? cmp : -cmp;
  });
  return list;
}
