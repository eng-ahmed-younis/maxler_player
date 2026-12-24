import 'dart:io';

import 'package:injectable/injectable.dart';
import 'package:on_audio_query/on_audio_query.dart';
import 'package:permission_handler/permission_handler.dart' as ph;
import 'package:photo_manager/photo_manager.dart';
import 'package:maxler_player/core/service/media/api/local_video_service.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';

@LazySingleton(as: LocalVideoService)
class LocalVideoServiceImpl implements LocalVideoService {
  // Notify Android MediaStore after file renames and deletions.
  final OnAudioQuery _mediaScanner;

  // Share the album and native count without retaining the whole library.
  Future<({AssetPathEntity? album, int count})>? _videoLibrary;
  Future<int>? _videoCount;
  Future<List<LocalVideoFile>>? _recentVideos;
  Future<({int count, List<LocalVideoFile> recent})>? _filesystemSummary;

  static const List<String> _coverWallpapers = [
    'https://images.unsplash.com/photo-1503899036084-c55cdd92da26?q=80&w=800&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?q=80&w=800&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?q=80&w=800&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1536440136628-849c177e76a1?q=80&w=800&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1478720568477-152d9b164e26?q=80&w=800&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c?q=80&w=800&auto=format&fit=crop',
  ];

  LocalVideoServiceImpl(this._mediaScanner);

  @override
  void clearCache() {
    _videoLibrary = null;
    _videoCount = null;
    _recentVideos = null;
    _filesystemSummary = null;
  }

  Future<AssetPathEntity?> _getVideoAlbum() async {
    await ph.Permission.videos.request();
    await ph.Permission.storage.request();

    final permission = await PhotoManager.requestPermissionExtend();
    if (!permission.hasAccess) return null;

    // Request only the virtual "Recent" or "All" album, which gathers
    // accessible videos without visiting each folder individually.
    final albums = await PhotoManager.getAssetPathList(
      type: RequestType.video,
      onlyAll: true,
    );
    return albums.isEmpty ? null : albums.first;
  }

  Future<({AssetPathEntity? album, int count})> _getVideoLibrary() async {
    final album = await _getVideoAlbum();
    return (album: album, count: await album?.assetCountAsync ?? 0);
  }

  Future<({AssetPathEntity? album, int count})> _resolveVideoLibrary() async {
    final lookup = _videoLibrary ??= _getVideoLibrary();
    try {
      return await lookup;
    } on Exception {
      if (identical(_videoLibrary, lookup)) _videoLibrary = null;
      return (album: null, count: 0);
    }
  }

  @override
  Stream<LocalVideoFile> scanVideos() async* {
    final (:album, :count) = await _resolveVideoLibrary();
    if (album != null && count > 0) {
      var foundVideo = false;
      // getAssetListPaged reads one batch at a time. Page 0 is the first
      // batch. Stop when the native page is short, even if files were skipped.
      const pageSize = 50;
      for (var page = 0; ; page++) {
        final assets = await album.getAssetListPaged(
          page: page,
          size: pageSize,
        );
        for (final asset in assets) {
          final video = await _videoFromAsset(asset);
          if (video != null) {
            foundVideo = true;
            yield video;
          }
        }
        if (assets.length < pageSize) break;
      }
      if (foundVideo) return;
    }

    await for (final file in _scanVideoFiles()) {
      final video = await _videoFromFile(file);
      if (video != null) yield video;
    }
  }

  Future<LocalVideoFile?> _videoFromFile(File file) async {
    final extension = file.path.split('.').last.toUpperCase();
    try {
      return LocalVideoFile(
        id: file.path.hashCode.toString(),
        title: file.uri.pathSegments.last,
        durationMs: 300000,
        path: file.path,
        fileSize: await file.length(),
        resolution: '1080p',
        mimeType: 'video/$extension'.toLowerCase(),
        tags: ['Local', extension],
        thumbnailUrl: _coverWallpaper(file.path),
      );
    } on FileSystemException {
      // The file may have been removed while scanning.
      return null;
    }
  }

  Future<LocalVideoFile?> _videoFromAsset(AssetEntity asset) async {
    try {
      final file = await asset.file;
      if (file == null || file.path.isEmpty) return null;

      final width = asset.width;
      final height = asset.height;
      final minDim = width < height ? width : height;
      final maxDim = width > height ? width : height;
      return LocalVideoFile(
        id: asset.id,
        title: asset.title ?? 'Video_${asset.id}.mp4',
        durationMs: asset.duration * 1000,
        path: file.path,
        fileSize: await file.length(),
        resolution: '${maxDim}x$minDim',
        mimeType: asset.mimeType ?? 'video/mp4',
        tags: ['Local', minDim > 0 ? '${minDim}p' : '1080p'],
        // Cards use the asset ID to request thumbnails after discovery.
        thumbnailAssetId: asset.id,
        thumbnailUrl: _coverWallpaper(file.path),
      );
    } on Exception {
      // A removed or unreadable video should not stop the scan.
      return null;
    }
  }

  String _coverWallpaper(String path) =>
      _coverWallpapers[path.hashCode % _coverWallpapers.length];

  Stream<File> _scanVideoFiles() async* {
    const directories = ['Download', 'Downloads', 'Movies', 'DCIM', 'Videos'];
    const extensions = {'mp4', 'mkv', 'avi', 'mov', 'webm', '3gp'};
    for (final name in directories) {
      final directory = Directory('/storage/emulated/0/$name');
      try {
        if (!await directory.exists()) continue;
        await for (final entity in directory.list(
          recursive: true,
          followLinks: false,
        )) {
          if (entity is File &&
              extensions.contains(entity.path.split('.').last.toLowerCase())) {
            yield entity;
          }
        }
      } on FileSystemException {
        continue;
      }
    }
  }

  @override
  Future<List<LocalVideoFile>> getVideoFiles() => getRecentVideos();

  @override
  Stream<LocalVideoFile> searchVideos(String query) {
    final normalizedQuery = query.trim().toLowerCase();
    if (normalizedQuery.isEmpty) return scanVideos();
    return scanVideos().where(
      (video) =>
          video.title.toLowerCase().contains(normalizedQuery) ||
          video.path.toLowerCase().contains(normalizedQuery) ||
          video.mimeType.toLowerCase().contains(normalizedQuery) ||
          video.tags.any((tag) => tag.toLowerCase().contains(normalizedQuery)),
    );
  }

  @override
  Future<Map<String, LocalVideoFile>> findVideos(
    Set<String> identifiers,
  ) async {
    final found = <String, LocalVideoFile>{};
    if (identifiers.isEmpty) return found;

    final unresolved = Set<String>.of(identifiers);
    final preview = _recentVideos;
    if (preview != null) {
      try {
        // Home may already be loading these same videos for its preview.
        for (final video in await preview) {
          if (unresolved.remove(video.id)) found[video.id] = video;
          if (unresolved.remove(video.path)) found[video.path] = video;
        }
      } on Exception {
        // A failed preview does not prevent targeted history lookups.
      }
    }
    if (unresolved.isEmpty) return found;

    final (:album, :count) = await _resolveVideoLibrary();
    final hasLibrary = album != null && count > 0;
    final remaining = <String>{};
    for (final id in unresolved) {
      if (!hasLibrary || id.startsWith('/')) {
        // Older history entries can refer to a file path or a filesystem ID.
        remaining.add(id);
        continue;
      }
      try {
        final asset = await AssetEntity.fromId(id);
        if (asset == null || asset.type != AssetType.video) continue;
        final video = await _videoFromAsset(asset);
        if (video != null) found[id] = video;
      } on Exception {
        continue;
      }
    }
    if (remaining.isNotEmpty) {
      await for (final video in scanVideos()) {
        if (remaining.remove(video.id)) found[video.id] = video;
        if (remaining.remove(video.path)) found[video.path] = video;
        if (remaining.isEmpty) break;
      }
    }
    return found;
  }

  @override
  Future<List<LocalVideoFile>> searchVideo(String query) =>
      searchVideos(query).take(50).toList();

  @override
  Future<List<LocalVideoFile>> getRecentVideos({int limit = 10}) async {
    // Cache only the small Home preview. Larger requests remain on demand.
    if (limit != 10) return scanVideos().take(limit).toList();
    final preview = _recentVideos ??= _loadRecentVideos();
    try {
      return await preview;
    } catch (_) {
      if (identical(_recentVideos, preview)) _recentVideos = null;
      rethrow;
    }
  }

  Future<List<LocalVideoFile>> _loadRecentVideos() async {
    final library = await _resolveVideoLibrary();
    if (library.count == 0) return (await _getFilesystemSummary()).recent;
    return List.unmodifiable(await scanVideos().take(10).toList());
  }

  @override
  Future<int> getVideoCount() async {
    final request = _videoCount ??= _loadVideoCount();
    try {
      return await request;
    } catch (_) {
      if (identical(_videoCount, request)) _videoCount = null;
      rethrow;
    }
  }

  Future<int> _loadVideoCount() async {
    final library = await _resolveVideoLibrary();
    if (library.count > 0) return library.count;
    return (await _getFilesystemSummary()).count;
  }

  Future<({int count, List<LocalVideoFile> recent})>
  _getFilesystemSummary() async {
    final summary = _filesystemSummary ??= _scanFilesystemSummary();
    try {
      return await summary;
    } catch (_) {
      if (identical(_filesystemSummary, summary)) _filesystemSummary = null;
      rethrow;
    }
  }

  Future<({int count, List<LocalVideoFile> recent})>
  _scanFilesystemSummary() async {
    // Home's preview and count share the fallback traversal. Keep metadata
    // only for the first ten playable files while counting the rest.
    var count = 0;
    final recent = <LocalVideoFile>[];
    await for (final file in _scanVideoFiles()) {
      count++;
      if (recent.length < 10) {
        final video = await _videoFromFile(file);
        if (video != null) recent.add(video);
      }
    }
    return (count: count, recent: List<LocalVideoFile>.unmodifiable(recent));
  }

  @override
  Future<LocalVideoFile> renameVideo({
    required LocalVideoFile video,
    required String newName,
  }) async {
    final oldPath = video.path;
    final file = File(oldPath);
    final name = newName.trim();
    if (name.isEmpty || name == '.' || name == '..' ||
        name.contains('/') || name.contains(r'\')) {
      throw ArgumentError.value(newName, 'newName', 'Invalid video filename');
    }
    if (!await file.exists()) throw FileSystemException('Video is missing', oldPath);

    final extension = file.uri.pathSegments.last.split('.').last;
    final hasExtension = file.uri.pathSegments.last.contains('.');
    final targetName = hasExtension && !name.toLowerCase().endsWith('.${extension.toLowerCase()}')
        ? '$name.$extension'
        : name;
    final target = File.fromUri(file.parent.uri.resolve(Uri.encodeComponent(targetName)));
    final newPath = target.path;
    if (target.uri != file.uri) {
      if (await target.exists()) {
        throw FileSystemException('A video with that name already exists', newPath);
      }
      await file.rename(newPath);
      try {
        await _mediaScanner.scanMedia(oldPath);
        await _mediaScanner.scanMedia(newPath);
      } catch (_) {
        // The rename succeeded even if Android could not refresh its index.
      }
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
      thumbnailAssetId: newPath == oldPath ? video.thumbnailAssetId : null,
      thumbnailUrl: video.thumbnailUrl,
    );

    clearCache();
    return updatedVideo;
  }

  @override
  Future<void> deleteVideo({required LocalVideoFile video}) async {
    final path = video.path;

    if (Uri.tryParse(path)?.hasScheme ?? false) {
      throw FileSystemException('Only local video files can be deleted', path);
    }
    final file = File(path);
    if (await file.exists()) await file.delete();

    try {
      await _mediaScanner.scanMedia(path);
    } catch (_) {}

    clearCache();
  }
}
