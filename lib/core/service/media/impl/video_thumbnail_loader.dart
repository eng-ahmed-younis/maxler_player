import 'dart:typed_data';

import 'package:get_thumbnail_video/index.dart';
import 'package:get_thumbnail_video/video_thumbnail.dart';
import 'package:photo_manager/photo_manager.dart';

import '../model/local_video_file.dart';

/// Generates display-sized previews for cards that request them.
class VideoThumbnailLoader {
  static const _capacity = 48;
  static const width = 480;
  static const _height = 320;

  // Insertion order tracks recency. A null result also gets cached so an
  // unreadable video does not trigger extraction on every scroll past it.
  final _cache = <LocalVideoFile, Uint8List?>{};

  // Home and Videos can request the same preview before it is ready.
  final _pending = <LocalVideoFile, Future<Uint8List?>>{};

  // Chain requests so only one native frame extraction runs at a time.
  Future<void> _tail = Future<void>.value();

  Future<Uint8List?> load(LocalVideoFile video) {
    if (_cache.containsKey(video)) {
      final bytes = _cache.remove(video);
      _cache[video] = bytes;
      return Future.value(bytes);
    }

    return _pending.putIfAbsent(video, () {
      final request = _tail
          .then((_) async {
            final bytes = await _extract(video);
            _cache[video] = bytes;
            if (_cache.length > _capacity) {
              _cache.remove(_cache.keys.first);
            }
            return bytes;
          })
          .whenComplete(() {
            _pending.remove(video);
          });

      // Let the next request run even if this one failed unexpectedly.
      _tail = request.then<void>((_) {}, onError: (Object _, StackTrace _) {});
      return request;
    });
  }

  Future<Uint8List?> _extract(LocalVideoFile video) async {
    // Media library entries can use the platform thumbnail provider.
    final assetId = video.thumbnailAssetId;
    if (assetId != null) {
      try {
        final asset = await AssetEntity.fromId(assetId);
        final bytes = await asset?.thumbnailDataWithOption(
          const ThumbnailOption(size: ThumbnailSize(width, _height)),
        );
        if (bytes != null && bytes.isNotEmpty) return bytes;
      } on Exception {
        // The file path can still supply a frame.
      }
    }

    final uri = Uri.tryParse(video.path);
    if (uri?.scheme == 'http' || uri?.scheme == 'https') return null;

    try {
      return await VideoThumbnail.thumbnailData(
        video: video.path,
        imageFormat: ImageFormat.JPEG,
        maxWidth: width,
        quality: 75,
      );
    } on Exception {
      return null;
    }
  }
}
