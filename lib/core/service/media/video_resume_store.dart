import 'dart:async';
import 'dart:convert';

import 'package:maxler_player/core/service/media/model/local_video_file.dart';
import 'package:shared_preferences/shared_preferences.dart';

typedef VideoResumeEntry = ({String id, String path, int positionMs});

class VideoResumeStore {
  static const _key = 'video_resume_positions';
  static const _limit = 25;
  static Future<void> _writes = Future.value();
  static final _changes = StreamController<void>.broadcast();
  static Stream<void> get changes => _changes.stream;

  static Future<void> notifyWhenSaved() async {
    await _writes;
    _changes.add(null);
  }

  static Future<List<VideoResumeEntry>> recent() async {
    await _writes;
    return _read(await SharedPreferences.getInstance());
  }

  static Future<Duration?> positionFor(LocalVideoFile video) async {
    for (final entry in await recent()) {
      if (entry.path == video.path) {
        return Duration(milliseconds: entry.positionMs);
      }
    }
    return null;
  }

  static Future<void> save(
    LocalVideoFile video, {
    required Duration position,
    required Duration duration,
  }) async {
    final shouldKeep =
        duration > Duration.zero &&
        position >= const Duration(seconds: 2) &&
        duration - position > const Duration(seconds: 2);
    final write = _writes.then((_) async {
      final prefs = await SharedPreferences.getInstance();
      final entries = _read(prefs);
      entries.removeWhere((entry) => entry.path == video.path);
      if (shouldKeep) {
        entries.insert(0, (
          id: video.id,
          path: video.path,
          positionMs: position.inMilliseconds,
        ));
      }
      await prefs.setString(
        _key,
        jsonEncode([
          for (final entry in entries.take(_limit))
            {'id': entry.id, 'path': entry.path, 'position': entry.positionMs},
        ]),
      );
    });
    _writes = write.then<void>((_) {}, onError: (Object _, StackTrace _) {});
    return write;
  }

  static List<VideoResumeEntry> _read(SharedPreferences prefs) {
    try {
      final records = jsonDecode(prefs.getString(_key) ?? '[]');
      if (records is! List) return [];
      return [
        for (final record in records)
          if (record case {
            'id': final String id,
            'path': final String path,
            'position': final int positionMs,
          })
            (id: id, path: path, positionMs: positionMs),
      ];
    } on FormatException {
      return [];
    }
  }
}
