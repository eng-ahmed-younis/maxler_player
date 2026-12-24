import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/media/impl/video_thumbnail_loader.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';

/// Shows a video preview without waiting for the rest of the library.
class LocalVideoThumbnail extends StatefulWidget {
  const LocalVideoThumbnail({
    super.key,
    required this.video,
    required this.placeholder,
    this.enabled = true,
  });

  final LocalVideoFile video;
  final Widget placeholder;
  final bool enabled;

  @override
  State<LocalVideoThumbnail> createState() => _LocalVideoThumbnailState();
}

class _LocalVideoThumbnailState extends State<LocalVideoThumbnail> {
  // Keep the same request across rebuilds. A recycled card starts a new
  // request when it receives a different video.
  Future<Uint8List?>? _thumbnail;

  @override
  void initState() {
    super.initState();
    if (widget.enabled) _loadThumbnail();
  }

  @override
  void didUpdateWidget(covariant LocalVideoThumbnail oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.video != widget.video) _thumbnail = null;
    if (widget.enabled && _thumbnail == null) _loadThumbnail();
  }

  void _loadThumbnail() {
    final bytes = widget.video.thumbnailBytes;
    _thumbnail = bytes == null || bytes.isEmpty
        ? serviceLocator<VideoThumbnailLoader>().load(widget.video)
        : Future.value(bytes);
  }

  Widget _buildFallback() {
    // Only request fallback artwork after local thumbnail extraction fails.
    final url = widget.video.thumbnailUrl;
    if (url == null || url.isEmpty) return widget.placeholder;

    return Image.network(
      url,
      fit: BoxFit.cover,
      cacheWidth: VideoThumbnailLoader.width,
      frameBuilder: (context, child, frame, wasSynchronouslyLoaded) =>
          frame == null ? widget.placeholder : child,
      errorBuilder: (_, _, _) => widget.placeholder,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_thumbnail == null) return widget.placeholder;

    return FutureBuilder<Uint8List?>(
      key: ValueKey(_thumbnail),
      future: _thumbnail,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return widget.placeholder;
        }

        final bytes = snapshot.data;
        if (bytes == null || bytes.isEmpty) return _buildFallback();

        return Image.memory(
          bytes,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => _buildFallback(),
        );
      },
    );
  }
}
