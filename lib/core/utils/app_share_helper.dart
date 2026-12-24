import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';
import 'package:share_plus/share_plus.dart';

abstract final class AppShareHelper {
  AppShareHelper._();

  /// Filters out sensitive or internal device metadata (e.g. file paths, default unknown tags).
  static String? _sanitizeField(String? input) {
    if (input == null) return null;
    final trimmed = input.trim();
    if (trimmed.isEmpty) return null;
    final lower = trimmed.toLowerCase();
    if (lower == '<unknown>' ||
        lower == 'unknown artist' ||
        lower == 'unknown album' ||
        lower == 'local storage' ||
        lower == 'unknown' ||
        trimmed.contains('/') ||
        trimmed.contains('\\')) {
      return null;
    }
    return trimmed;
  }

  /// Formats and shares an audio track with a privacy-focused card layout.
  static Future<void> shareAudioTrack(LocalAudioTrack track) async {
    final path = track.path;
    final isOnline = path.startsWith('http://') || path.startsWith('https://');

    final audioSpec = track.formattedAudioSpec;
    final qualityStr = audioSpec.isNotEmpty
        ? '${track.fileFormat.toUpperCase()} • $audioSpec'
        : track.fileFormat.toUpperCase();

    final cleanArtist = _sanitizeField(track.artist);
    final cleanAlbum = _sanitizeField(track.album);

    final buffer = StringBuffer();
    buffer.writeln('🎧 Maxler Player | Audio Track');
    buffer.writeln('━━━━━━━━━━━━━━━━━━━━━━━━');
    buffer.writeln('🎵 Track: ${track.title}');
    if (cleanArtist != null) {
      buffer.writeln('👤 Artist: $cleanArtist');
    }
    if (cleanAlbum != null) {
      buffer.writeln('💿 Album: $cleanAlbum');
    }
    buffer.writeln('⏱️ Duration: ${track.durationFormatted}');
    buffer.writeln('🔊 Quality: $qualityStr');
    if (isOnline) {
      buffer.writeln('🔗 Stream URL: $path');
    }
    buffer.write('✨ Shared via Maxler Player — Premium Acoustic Player');

    final message = buffer.toString();

    try {
      if (isOnline) {
        await SharePlus.instance.share(
          ShareParams(
            text: message,
            uri: Uri.tryParse(path),
          ),
        );
      } else {
        await SharePlus.instance.share(
          ShareParams(
            files: [XFile(path)],
            text: message,
          ),
        );
      }
    } catch (_) {}
  }

  /// Formats and shares a video file with a privacy-focused card layout.
  static Future<void> shareVideoFile(LocalVideoFile video) async {
    final path = video.path;
    final isOnline = path.startsWith('http://') || path.startsWith('https://');
    final format = path.contains('.') ? path.split('.').last.toUpperCase() : 'VIDEO';

    final buffer = StringBuffer();
    buffer.writeln('🎬 Maxler Player | Video Media');
    buffer.writeln('━━━━━━━━━━━━━━━━━━━━━━━━');
    buffer.writeln('🎥 Title: ${video.title}');
    if (video.resolution.isNotEmpty) {
      buffer.writeln('📺 Resolution: ${video.resolution}');
    }
    buffer.writeln('⏱️ Duration: ${video.durationFormatted}');
    buffer.writeln('📦 Format: $format • ${video.fileSizeFormatted}');
    if (isOnline) {
      buffer.writeln('🔗 Stream URL: $path');
    }
    buffer.write('✨ Shared via Maxler Player — Premium Audio & Video Vault');

    final message = buffer.toString();

    try {
      if (isOnline) {
        await SharePlus.instance.share(
          ShareParams(
            text: message,
            uri: Uri.tryParse(path),
          ),
        );
      } else {
        await SharePlus.instance.share(
          ShareParams(
            files: [XFile(path)],
            text: message,
          ),
        );
      }
    } catch (_) {}
  }
}
