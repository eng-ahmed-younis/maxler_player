import 'dart:convert';
import 'dart:io';

import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:shared_preferences/shared_preferences.dart';

typedef AudioResumeEntry = ({LocalAudioTrack track, Duration position});

/// Persists the latest unfinished local audio session.
abstract final class AudioResumeStore {
  static const _key = 'audio_resume_position';
  static Future<void> _writes = Future.value();

  static bool supports(LocalAudioTrack track) {
    final uri = Uri.tryParse(track.path);
    return track.path.isNotEmpty &&
        uri != null &&
        (!uri.hasScheme || uri.isScheme('file') || uri.isScheme('asset'));
  }

  static Future<AudioResumeEntry?> read() async {
    await _writes;
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_key);
      if (raw == null) return null;
      final data = jsonDecode(raw);
      if (data case {
        'id': final int id,
        'title': final String title,
        'artist': final String artist,
        'album': final String album,
        'path': final String path,
        'duration': final int duration,
        'size': final int size,
        'format': final String format,
        'position': final int position,
      }) {
        final track = LocalAudioTrack(
          id: id,
          title: title,
          artist: artist,
          album: album,
          albumId: data['albumId'] as int?,
          path: path,
          durationMs: duration,
          fileSize: size,
          fileFormat: format,
          albumArtUri: data['artwork'] as String?,
          bitrate: data['bitrate'] as int?,
          sampleRate: data['sampleRate'] as int?,
        );
        if (!supports(track) || position <= 0 || position >= duration) {
          return null;
        }
        final uri = Uri.parse(path);
        if (!path.startsWith('assets/') && !uri.isScheme('asset')) {
          final file = uri.isScheme('file') ? File.fromUri(uri) : File(path);
          if (!await file.exists()) return null;
        }
        return (track: track, position: Duration(milliseconds: position));
      }
    } catch (_) {
      // A missing file or an invalid saved entry should hide the shortcut.
    }
    return null;
  }

  static Future<void> save(
    LocalAudioTrack track, {
    required Duration position,
    required Duration duration,
  }) {
    if (!supports(track) || duration <= Duration.zero) return Future.value();
    final write = _writes.then((_) async {
      final prefs = await SharedPreferences.getInstance();
      if (position < const Duration(seconds: 1) ||
          duration - position <= const Duration(seconds: 2)) {
        final current = prefs.getString(_key);
        if (current != null) {
          if (jsonDecode(current) case {'path': final String path}) {
            if (path == track.path) await prefs.remove(_key);
          }
        }
        return;
      }
      await prefs.setString(_key, jsonEncode({
        'id': track.id,
        'title': track.title,
        'artist': track.artist,
        'album': track.album,
        'albumId': track.albumId,
        'path': track.path,
        'duration': duration.inMilliseconds,
        'size': track.fileSize,
        'format': track.fileFormat,
        'position': position.inMilliseconds,
        'artwork': track.albumArtUri,
        'bitrate': track.bitrate,
        'sampleRate': track.sampleRate,
      }));
    });
    // Storage errors must never interrupt playback or delay the next write.
    return _writes = write.then<void>((_) {}, onError: (Object _, StackTrace _) {});
  }
}
