import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:on_audio_query/on_audio_query.dart';

class AudioTrackArtwork extends StatelessWidget {
  const AudioTrackArtwork({
    super.key,
    required this.track,
    required this.size,
    required this.placeholder,
  });

  final LocalAudioTrack? track;
  final double size;
  final Widget placeholder;

  @override
  Widget build(BuildContext context) {
    final source = track?.albumArtUri;
    final uri = source == null ? null : Uri.tryParse(source);
    final pixels = (size * MediaQuery.devicePixelRatioOf(context)).ceil();

    final ImageProvider<Object>? image = switch (uri?.scheme) {
      'http' || 'https' => NetworkImage(source!),
      'asset' => AssetImage(uri!.path.replaceFirst(RegExp(r'^/'), '')),
      'file' => FileImage(File.fromUri(uri!)),
      '' when source!.startsWith('assets/') => AssetImage(source),
      '' when source!.startsWith('/') => FileImage(File(source)),
      _ => null,
    };

    if (image == null) return _localArtwork(pixels);
    return Image(
      image: ResizeImage.resizeIfNeeded(pixels, null, image),
      width: size,
      height: size,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => _localArtwork(pixels),
    );
  }

  Widget _localArtwork(int pixels) {
    final current = track;
    if (current == null || current.id <= 0) return placeholder;
    final mediaScheme = Uri.tryParse(current.path)?.scheme;
    if (mediaScheme == 'http' || mediaScheme == 'https') return placeholder;

    return _LocalAudioArtwork(
      key: ValueKey((current.id, current.albumId, pixels)),
      trackId: current.id,
      albumId: current.albumId,
      size: size,
      pixels: pixels,
      placeholder: placeholder,
    );
  }
}

class _LocalAudioArtwork extends StatefulWidget {
  const _LocalAudioArtwork({
    super.key,
    required this.trackId,
    required this.albumId,
    required this.size,
    required this.pixels,
    required this.placeholder,
  });

  final int trackId;
  final int? albumId;
  final double size;
  final int pixels;
  final Widget placeholder;

  @override
  State<_LocalAudioArtwork> createState() => _LocalAudioArtworkState();
}

class _LocalAudioArtworkState extends State<_LocalAudioArtwork> {
  // Retain the same lookup across mini-player and card rebuilds.
  late final Future<Uint8List?> _artwork = _loadArtwork();

  Future<Uint8List?> _loadArtwork() async {
    final query = OnAudioQuery();

    // 1. Query audio track artwork with requested size
    var bytes = await _queryArtwork(query, widget.trackId, ArtworkType.AUDIO, size: widget.pixels);
    if (bytes != null) return bytes;

    // 2. Query audio track artwork with standard fallback size (200px)
    bytes = await _queryArtwork(query, widget.trackId, ArtworkType.AUDIO, size: 200);
    if (bytes != null) return bytes;

    // 3. Query audio track artwork without size restriction
    bytes = await _queryArtwork(query, widget.trackId, ArtworkType.AUDIO);
    if (bytes != null) return bytes;

    // 4. Fallback to album artwork if albumId is available
    final albumId = widget.albumId;
    if (albumId != null && albumId > 0) {
      bytes = await _queryArtwork(query, albumId, ArtworkType.ALBUM, size: widget.pixels);
      if (bytes != null) return bytes;

      bytes = await _queryArtwork(query, albumId, ArtworkType.ALBUM, size: 200);
      if (bytes != null) return bytes;

      bytes = await _queryArtwork(query, albumId, ArtworkType.ALBUM);
      if (bytes != null) return bytes;
    }

    return null;
  }

  Future<Uint8List?> _queryArtwork(
    OnAudioQuery query,
    int id,
    ArtworkType type, {
    int? size,
  }) async {
    try {
      final bytes = await query.queryArtwork(
        id,
        type,
        format: ArtworkFormat.JPEG,
        size: size ?? 200,
      );
      return (bytes == null || bytes.isEmpty) ? null : bytes;
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Uint8List?>(
      future: _artwork,
      builder: (context, snapshot) {
        final bytes = snapshot.data;
        if (bytes == null) return widget.placeholder;
        return Image.memory(
          bytes,
          width: widget.size,
          height: widget.size,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => widget.placeholder,
        );
      },
    );
  }
}
