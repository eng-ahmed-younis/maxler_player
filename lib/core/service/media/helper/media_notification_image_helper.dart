import 'dart:io';
import 'package:flutter/services.dart';
import 'package:get_thumbnail_video/index.dart';
import 'package:get_thumbnail_video/video_thumbnail.dart';
import 'package:path_provider/path_provider.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';

class MediaNotificationImageHelper {
  static Uri? _cachedFallbackUri;

  /// Retrieves or creates a fallback cover artwork file URI for media notifications.
  static Future<Uri?> getFallbackArtworkUri() async {
    if (_cachedFallbackUri != null) {
      final file = File(_cachedFallbackUri!.toFilePath());
      if (await file.exists()) {
        return _cachedFallbackUri;
      }
    }

    try {
      final tempDir = await getTemporaryDirectory();
      final fallbackFile = File('${tempDir.path}/maxler_fallback_cover.png');

      if (!await fallbackFile.exists()) {
        final ByteData data = await rootBundle.load('assets/images/launcher/app_launcher.png');
        final bytes = data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
        await fallbackFile.writeAsBytes(bytes, flush: true);
      }

      _cachedFallbackUri = Uri.file(fallbackFile.path);
      return _cachedFallbackUri;
    } catch (_) {
      return null;
    }
  }

  /// Resolves the artwork URI for an audio track (track artwork, local file, or fallback).
  static Future<Uri?> getAudioTrackArtworkUri(LocalAudioTrack track) async {
    final artUriStr = track.albumArtUri;
    if (artUriStr != null && artUriStr.isNotEmpty) {
      try {
        if (artUriStr.startsWith('assets/') || artUriStr.startsWith('asset:///')) {
          final assetPath = artUriStr.startsWith('asset:///')
              ? artUriStr.replaceFirst('asset:///', '')
              : artUriStr;
          final tempDir = await getTemporaryDirectory();
          final fileName = assetPath.split('/').last;
          final tempFile = File('${tempDir.path}/$fileName');
          if (!await tempFile.exists()) {
            final ByteData data = await rootBundle.load(assetPath);
            final bytes = data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
            await tempFile.writeAsBytes(bytes, flush: true);
          }
          return Uri.file(tempFile.path);
        } else if (artUriStr.startsWith('http://') ||
            artUriStr.startsWith('https://') ||
            artUriStr.startsWith('content://') ||
            artUriStr.startsWith('file://')) {
          final uri = Uri.parse(artUriStr);
          if (uri.scheme == 'file') {
            final file = File(uri.toFilePath());
            if (await file.exists()) return uri;
          } else {
            return uri;
          }
        } else {
          final file = File(artUriStr);
          if (await file.exists()) {
            return Uri.file(file.path);
          }
        }
      } catch (_) {}
    }

    return await getFallbackArtworkUri();
  }

  /// Resolves or generates the thumbnail URI for a video file (thumbnail bytes, video frame, or fallback).
  static Future<Uri?> getVideoThumbnailUri(LocalVideoFile video) async {
    try {
      final tempDir = await getTemporaryDirectory();
      final sanitizedId = video.id.replaceAll(RegExp(r'[^a-zA-Z0-9_\-]'), '_');
      final thumbFile = File('${tempDir.path}/thumb_video_$sanitizedId.jpg');

      if (await thumbFile.exists() && (await thumbFile.length()) > 0) {
        return Uri.file(thumbFile.path);
      }

      // 1. If video model has pre-generated thumbnail bytes, write them out
      if (video.thumbnailBytes != null && video.thumbnailBytes!.isNotEmpty) {
        await thumbFile.writeAsBytes(video.thumbnailBytes!, flush: true);
        return Uri.file(thumbFile.path);
      }

      // 2. Otherwise, extract a video frame thumbnail if video path is a valid local file
      if (!video.path.startsWith('http://') && !video.path.startsWith('https://')) {
        final videoFile = File(video.path);
        if (await videoFile.exists()) {
          final generatedBytes = await VideoThumbnail.thumbnailData(
            video: video.path,
            imageFormat: ImageFormat.JPEG,
            maxWidth: 600,
            quality: 75,
          );
          if (generatedBytes.isNotEmpty) {
            await thumbFile.writeAsBytes(generatedBytes, flush: true);
            return Uri.file(thumbFile.path);
          }
        }
      }
    } catch (_) {}

    return await getFallbackArtworkUri();
  }
}
