import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:on_audio_query/on_audio_query.dart';
import 'package:permission_handler/permission_handler.dart' as ph;
import 'package:maxler_player/core/constants/sort/audio_sort_order.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_type.dart';
import 'package:maxler_player/core/service/media/api/local_audio_service.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/utils/default_values.dart';

@LazySingleton(as: LocalAudioService)
class LocalAudioServiceImpl implements LocalAudioService {
  // Native platform plugin from 'on_audio_query' package used to query local audio files (MediaStore on Android).
  // and native iOS MPMediaQuery / MediaPlayer (not built into core SDK).
  final OnAudioQuery _audioQuery;

  // A single future covers both discovery paths and keeps successful empty
  // results available until a rescan.
  Future<List<LocalAudioTrack>>? _audioScan;

  LocalAudioServiceImpl(this._audioQuery);

  @override
  void clearCache() {
    _audioScan = null;
  }

  Future<List<SongModel>> _querySongsSafely() async {
    try {
      final hasPermission = Platform.isAndroid
          ? await ph.Permission.audio.isGranted ||
                await ph.Permission.storage.isGranted
          : await _audioQuery.permissionsStatus();
      if (!hasPermission) return <SongModel>[];

      return await _audioQuery.querySongs(
        sortType: SongSortType.DATE_ADDED,
        orderType: OrderType.DESC_OR_GREATER,
        uriType: UriType.EXTERNAL,
        ignoreCase: true,
      );
    } catch (e) {
      debugPrint('Error querying songs via OnAudioQuery: $e');
      return <SongModel>[];
    }
  }

  @override
  Future<List<LocalAudioTrack>> getAudioTracks({
    AudioSortType sortType = DefaultValues.defaultAudioSortType,
    AudioSortOrder sortOrder = DefaultValues.defaultAudioSortOrder,
  }) async {
    final tracks = await _getAudioScan();
    if (tracks.isEmpty) return tracks;
    // Keep a canonical order so concurrent requests can sort independently.
    if (sortType == AudioSortType.dateAdded) {
      return sortOrder == AudioSortOrder.descending
          ? tracks
          : tracks.reversed.toList();
    }
    return compute(_sortAudioTracksInIsolate, (
      tracks: tracks,
      sortType: sortType,
      sortOrder: sortOrder,
    ));
  }

  Future<List<LocalAudioTrack>> _getAudioScan() async {
    final scan = _audioScan ??= _scanAudioTracks();
    try {
      return await scan;
    } catch (_) {
      // An older request finishing after Rescan must not clear the new scan.
      if (identical(_audioScan, scan)) _audioScan = null;
      rethrow;
    }
  }

  Future<List<LocalAudioTrack>> _scanAudioTracks() async {
    final tracksMap = <String, LocalAudioTrack>{};

    // 1. Query via OnAudioQuery
    try {
      final songs = await _querySongsSafely();

      for (final song in songs) {
        if (song.data.isNotEmpty) {
          tracksMap[song.data] = LocalAudioTrack(
            id: song.id,
            title: song.title.isNotEmpty ? song.title : 'Unknown Title',
            artist: song.artist != null && song.artist != '<unknown>'
                ? song.artist!
                : 'Unknown Artist',
            album: song.album != null && song.album != '<unknown>'
                ? song.album!
                : 'Unknown Album',
            albumId: song.album != null && song.album != '<unknown>'
                ? song.albumId
                : null,
            durationMs: song.duration ?? 0,
            path: song.data,
            fileSize: song.size,
            fileFormat: song.fileExtension.isNotEmpty
                ? song.fileExtension
                : 'mp3',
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
              await for (final entity in dir.list(
                recursive: true,
                followLinks: false,
              )) {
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
                          ? name
                                .substring(0, name.lastIndexOf('.'))
                                .replaceAll('_', ' ')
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
                        durationMs: 0,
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

    return List.unmodifiable(tracksMap.values);
  }

  @override
  Future<List<LocalAudioTrack>> getAudioTracksByArtist(String artist) async {
    final all = await _getAudioScan();
    return all.where((track) {
      return track.artist.toLowerCase().contains(artist.toLowerCase());
    }).toList();
  }

  @override
  Future<List<LocalAudioTrack>> getAudioTracksByAlbum(String album) async {
    final all = await _getAudioScan();
    return all.where((track) {
      return track.album.toLowerCase().contains(album.toLowerCase());
    }).toList();
  }

  @override
  Future<List<LocalAudioTrack>> searchAudio(String query) async {
    final all = await _getAudioScan();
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
  Future<List<LocalAudioTrack>> getRecentAudios({int limit = 10}) async {
    final all = await _getAudioScan();
    return all.take(limit).toList();
  }

  @override
  Future<int> getAudioCount() async {
    final all = await _getAudioScan();
    return all.length;
  }
}

/// Helper function to sort audio tracks off the main thread in a background Isolate
List<LocalAudioTrack> _sortAudioTracksInIsolate(
  ({
    List<LocalAudioTrack> tracks,
    AudioSortType sortType,
    AudioSortOrder sortOrder,
  })
  params,
) {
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
