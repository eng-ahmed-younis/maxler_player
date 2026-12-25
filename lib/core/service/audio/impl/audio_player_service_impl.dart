import 'dart:io';
import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import 'package:just_audio/just_audio.dart';
import 'package:audio_session/audio_session.dart';
import 'package:path_provider/path_provider.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/service/media/audio_resume_store.dart';
import 'package:maxler_player/core/service/audio/api/audio_player_service.dart';
import 'package:maxler_player/core/service/audio/impl/audio_player_handler.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';

@LazySingleton(as: AudioPlayerService)
class AudioPlayerServiceImpl implements AudioPlayerService {
  final AudioPlayer _player;
  LocalAudioTrack? _currentTrack;
  final _tracks = StreamController<LocalAudioTrack>.broadcast();
  List<LocalAudioTrack> _queue = const [];
  Future<void> _loadTail = Future.value();
  bool _isSessionConfigured = false;
  StreamSubscription<Duration>? _positionCheckpoints;
  LocalAudioTrack? _checkpointTrack;
  Duration? _lastCheckpoint;

  Timer? _sleepTimer;
  Duration? _remainingSleepTime;
  final _sleepTimerController = StreamController<Duration?>.broadcast();
  StreamSubscription<PlayerState>? _sleepPlayerStateSub;

  AudioPlayerServiceImpl(this._player);

  Future<void> _ensureAudioSessionActive() async {
    try {
      final session = await AudioSession.instance;
      if (!_isSessionConfigured) {
        await session.configure(const AudioSessionConfiguration.music());
        _isSessionConfigured = true;
      }
      await session.setActive(true);
    } catch (_) {}
  }

  @override
  Stream<PlayerState> get playerStateStream => _player.playerStateStream;

  @override
  Stream<Duration> get positionStream => _player.positionStream;

  @override
  Stream<Duration?> get durationStream => _player.durationStream;

  @override
  LocalAudioTrack? get currentTrack => _currentTrack;

  @override
  Stream<LocalAudioTrack> get trackStream => _tracks.stream;

  @override
  bool get isPlaying => _player.playing;

  @override
  double get volume => _player.volume;

  @override
  Stream<double> get volumeStream => _player.volumeStream;

  @override
  List<LocalAudioTrack> get queue => _queue;

  @override
  bool get shouldAdvanceOnCompletion =>
      _player.loopMode == LoopMode.off && _sleepPlayerStateSub == null;

  @override
  Future<void> playTrack(
    LocalAudioTrack track, {
    List<LocalAudioTrack>? queue,
    Duration? initialPosition,
  }) {
    final request = _loadTail.then((_) => _openTrack(track, queue, initialPosition));
    // Source changes run in order. A failed load does not block the next one.
    _loadTail = request.then<void>(
      (_) {},
      onError: (Object _, StackTrace _) {},
    );
    return request;
  }

  Future<void> _openTrack(
    LocalAudioTrack track,
    List<LocalAudioTrack>? queue,
    Duration? initialPosition,
  ) async {
    await _ensureAudioSessionActive();
    var uri = Uri.parse(track.path);
    if (track.path.isEmpty) throw ArgumentError('Empty audio source');
    await _player.pause();
    await savePlaybackPosition();
    _checkpointTrack = null;
    await _positionCheckpoints?.cancel();
    _positionCheckpoints = null;

    if (track.path.startsWith('assets/') || uri.scheme == 'asset') {
      final assetPath = uri.scheme == 'asset'
          ? uri.path.substring(1)
          : track.path;
      try {
        final tempDir = await getTemporaryDirectory();
        final audioCache = Directory.fromUri(
          tempDir.uri.resolve('audio_assets/'),
        );
        await audioCache.create(recursive: true);
        final cacheName = base64Url.encode(utf8.encode(assetPath));
        final extension = assetPath.split('.').last;
        final tempFile = File.fromUri(
          audioCache.uri.resolve(
            '$cacheName.${Uri.encodeComponent(extension)}',
          ),
        );
        if (!await tempFile.exists()) {
          final data = await rootBundle.load(assetPath);
          await tempFile.writeAsBytes(
            data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
            flush: true,
          );
        }
        await _player.setFilePath(tempFile.path);
      } on Exception {
        await _player.setAudioSource(AudioSource.asset(assetPath));
      }
    } else if (uri.scheme == 'http' ||
        uri.scheme == 'https' ||
        uri.scheme == 'content' ||
        uri.scheme == 'file') {
      if (uri.host == 'api.audius.co' &&
          !uri.queryParameters.containsKey('app_name')) {
        uri = uri.replace(
          queryParameters: {...uri.queryParameters, 'app_name': 'MaxlerPlayer'},
        );
      }
      await _player.setAudioSource(AudioSource.uri(uri));
    } else {
      await _player.setAudioSource(AudioSource.uri(Uri.file(track.path)));
    }

    try {
      if (initialPosition != null && initialPosition > Duration.zero) {
        final duration = _player.duration;
        if (duration == null || initialPosition < duration) {
          await _player.seek(initialPosition);
        }
      }
      await _startPlayback();
    } catch (_) {
      await _player.pause();
      rethrow;
    }
    _currentTrack = track;
    _queue = queue != null && queue.contains(track)
        ? List<LocalAudioTrack>.unmodifiable(queue)
        : List<LocalAudioTrack>.unmodifiable([track]);
    _tracks.add(track);
    if (AudioResumeStore.supports(track)) {
      _checkpointTrack = track;
      _lastCheckpoint = initialPosition ?? Duration.zero;
      _positionCheckpoints = _player.positionStream.listen((position) {
        if ((position - (_lastCheckpoint ?? Duration.zero)).abs() >=
            const Duration(seconds: 3)) {
          unawaited(_checkpoint(position));
        }
      });
    }

    if (serviceLocator.isRegistered<AudioPlayerHandler>()) {
      await serviceLocator<AudioPlayerHandler>()
          .updateTrack(track)
          .catchError(
            (Object error) =>
                debugPrint('Unable to update audio metadata: $error'),
          );
    }
  }

  Future<void> _startPlayback() async {
    // just_audio's play future lasts until playback ends or pauses. Wait for
    // the new source to advance instead, so callers can record a real start.
    final started = Completer<void>();
    final positions = _player.positionStream.listen((position) {
      if (_player.playing && position > Duration.zero && !started.isCompleted) {
        started.complete();
      }
    });
    unawaited(
      _player.play().then<void>(
        (_) {
          if (!started.isCompleted) {
            started.completeError(
              StateError('Audio stopped before playback started'),
            );
          }
        },
        onError: (Object error, StackTrace stack) {
          if (!started.isCompleted) {
            started.completeError(error, stack);
          } else {
            debugPrint('Audio playback failed: $error');
          }
        },
      ),
    );
    try {
      await started.future.timeout(const Duration(seconds: 10));
    } finally {
      await positions.cancel();
    }
  }

  Future<void> play() async {
    await _ensureAudioSessionActive();
    await _player.play();
  }

  @override
  Future<void> pause() async {
    await _player.pause();
    await savePlaybackPosition();
  }

  @override
  Future<void> resume() async {
    await _ensureAudioSessionActive();
    await _player.play();
  }

  @override
  Future<void> stop() async {
    await _player.pause();
    await savePlaybackPosition();
    _checkpointTrack = null;
    await _positionCheckpoints?.cancel();
    _positionCheckpoints = null;
    await _player.seek(Duration.zero);
    await _player.stop();
  }

  @override
  Future<void> togglePlayPause() async {
    if (_player.processingState == ProcessingState.completed) {
      await _player.seek(Duration.zero);
      if (!_player.playing) await play();
    } else if (_player.playing) {
      await pause();
    } else if (_currentTrack != null &&
        _player.processingState == ProcessingState.idle) {
      await playTrack(_currentTrack!, queue: _queue);
    } else {
      await play();
    }
  }

  @override
  Future<void> seek(Duration position) async {
    await _player.seek(position);
    await savePlaybackPosition();
  }

  @override
  Future<void> savePlaybackPosition() async {
    if (_checkpointTrack != null) await _checkpoint(_player.position);
  }

  Future<void> _checkpoint(Duration position) async {
    final track = _checkpointTrack;
    if (track == null || _lastCheckpoint == position) return;
    final duration = _player.duration ?? Duration(milliseconds: track.durationMs);
    _lastCheckpoint = position;
    await AudioResumeStore.save(track, position: position, duration: duration);
  }

  @override
  Future<void> setVolume(double volume) async {
    final clamped = volume.clamp(0.0, 1.0);
    await _player.setVolume(clamped);
  }

  @override
  double get speed => _player.speed;

  @override
  Stream<double> get speedStream => _player.speedStream;

  @override
  Future<void> setSpeed(double speed) async {
    final clamped = speed.clamp(0.25, 4.0);
    await _player.setSpeed(clamped);
  }

  @override
  Stream<Duration?> get sleepTimerStream => _sleepTimerController.stream;

  @override
  Duration? get remainingSleepTime => _remainingSleepTime;

  @override
  bool get sleepTimerEndsWithTrack => _sleepPlayerStateSub != null;

  @override
  void setSleepTimer(Duration? duration, {bool endOfTrack = false}) {
    cancelSleepTimer();
    if (duration == null && !endOfTrack) return;

    if (endOfTrack) {
      _sleepPlayerStateSub = playerStateStream.listen((state) {
        if (state.processingState == ProcessingState.completed) {
          pause();
          cancelSleepTimer();
        }
      });
      _sleepTimerController.add(null);
      return;
    }

    if (duration != null) {
      _remainingSleepTime = duration;
      _sleepTimerController.add(_remainingSleepTime);

      _sleepTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (_remainingSleepTime == null) {
          timer.cancel();
          return;
        }

        if (_remainingSleepTime!.inSeconds <= 1) {
          _remainingSleepTime = null;
          _sleepTimerController.add(null);
          timer.cancel();
          pause();
        } else {
          _remainingSleepTime = Duration(
            seconds: _remainingSleepTime!.inSeconds - 1,
          );
          _sleepTimerController.add(_remainingSleepTime);
        }
      });
    }
  }

  void cancelSleepTimer() {
    _sleepTimer?.cancel();
    _sleepTimer = null;
    _sleepPlayerStateSub?.cancel();
    _sleepPlayerStateSub = null;
    _remainingSleepTime = null;
    _sleepTimerController.add(null);
  }

  @override
  bool get isShuffleModeEnabled => _player.shuffleModeEnabled;

  @override
  Future<void> setShuffleModeEnabled(bool enabled) async {
    await _player.setShuffleModeEnabled(enabled);
  }

  @override
  LoopMode get loopMode => _player.loopMode;

  @override
  Future<void> setLoopMode(LoopMode loopMode) async {
    await _player.setLoopMode(loopMode);
  }
}
