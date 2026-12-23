import 'dart:io';
import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import 'package:just_audio/just_audio.dart';
import 'package:audio_session/audio_session.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/service/audio/api/audio_player_service.dart';
import 'package:maxler_player/core/service/audio/impl/audio_player_handler.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';

@LazySingleton(as: AudioPlayerService)
class AudioPlayerServiceImpl implements AudioPlayerService {
  final AudioPlayer _player;
  LocalAudioTrack? _currentTrack;
  bool _isSessionConfigured = false;

  Timer? _sleepTimer;
  Duration? _remainingSleepTime;
  final _sleepTimerController = StreamController<Duration?>.broadcast();
  StreamSubscription<PlayerState>? _sleepPlayerStateSub;

  bool _isBitPerfectEnabled = true;
  bool _isGaplessPlaybackEnabled = true;
  bool _isReplayGainEnabled = false;

  AudioPlayerServiceImpl(this._player) {
    _loadStoredPreferences();
  }

  Future<void> _loadStoredPreferences() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _isBitPerfectEnabled = prefs.getBool('dsp_bit_perfect') ?? true;
      _isGaplessPlaybackEnabled = prefs.getBool('dsp_gapless') ?? true;
      _isReplayGainEnabled = prefs.getBool('dsp_replay_gain') ?? false;
    } catch (_) {}
  }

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
  bool get isPlaying => _player.playing;

  @override
  double get volume => _player.volume;

  @override
  Stream<double> get volumeStream => _player.volumeStream;

  @override
  Future<void> playTrack(LocalAudioTrack track) async {
    await _ensureAudioSessionActive();

    _currentTrack = track;
    try {
      if (serviceLocator.isRegistered<AudioPlayerHandler>()) {
        final handler = serviceLocator<AudioPlayerHandler>();
        await handler.updateTrack(track);
      }
    } catch (_) {}

    try {
      if (_player.volume <= 0.001) {
        await _player.setVolume(1.0);
      }

      String url = track.path;

      if (url.startsWith('assets/') || url.startsWith('asset:///')) {
        final assetPath = url.startsWith('asset:///')
            ? url.replaceFirst('asset:///', '')
            : url;
        try {
          final tempDir = await getTemporaryDirectory();
          final fileName = assetPath.split('/').last;
          final tempFile = File('${tempDir.path}/$fileName');
          if (!await tempFile.exists()) {
            final ByteData data = await rootBundle.load(assetPath);
            final bytes = data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
            await tempFile.writeAsBytes(bytes, flush: true);
          }
          await _player.setFilePath(tempFile.path);
        } catch (_) {
          await _player.setAudioSource(AudioSource.asset(assetPath));
        }
      } else if (url.startsWith('http://') || url.startsWith('https://')) {
        if (url.contains('api.audius.co') && !url.contains('app_name=')) {
          url = '$url?app_name=MaxlerPlayer';
        }
        await _player.setAudioSource(AudioSource.uri(Uri.parse(url)));
      } else if (url.startsWith('content://') || url.startsWith('file://')) {
        await _player.setAudioSource(AudioSource.uri(Uri.parse(url)));
      } else {
        final file = File(url);
        if (await file.exists()) {
          try {
            await _player.setFilePath(url);
          } catch (_) {
            await _player.setAudioSource(AudioSource.uri(Uri.file(url)));
          }
        } else {
          await _player.setAudioSource(AudioSource.uri(Uri.file(url)));
        }
      }

      await _player.play();
    } catch (e) {
      debugPrint('Error playing custom stream URL: $e');
    }
  }

  Future<void> play() async {
    await _ensureAudioSessionActive();
    if (_player.volume <= 0.001) {
      await _player.setVolume(1.0);
    }
    await _player.play();
  }

  @override
  Future<void> pause() async {
    await _player.pause();
  }

  @override
  Future<void> resume() async {
    await _ensureAudioSessionActive();
    if (_player.volume <= 0.001) {
      await _player.setVolume(1.0);
    }
    await _player.play();
  }

  @override
  Future<void> stop() async {
    await _player.pause();
    await _player.seek(Duration.zero);
    await _player.stop();
  }

  @override
  Future<void> togglePlayPause() async {
    if (_player.playing) {
      await _player.pause();
    } else if (_currentTrack != null && _player.processingState == ProcessingState.idle) {
      await playTrack(_currentTrack!);
    } else {
      await play();
    }
  }

  @override
  Future<void> seek(Duration position) async {
    await _player.seek(position);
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
          _remainingSleepTime = Duration(seconds: _remainingSleepTime!.inSeconds - 1);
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

  @override
  bool get isBitPerfectEnabled => _isBitPerfectEnabled;

  @override
  void setBitPerfectEnabled(bool enabled) {
    _isBitPerfectEnabled = enabled;
    SharedPreferences.getInstance().then((prefs) => prefs.setBool('dsp_bit_perfect', enabled));
  }

  @override
  bool get isGaplessPlaybackEnabled => _isGaplessPlaybackEnabled;

  @override
  void setGaplessPlaybackEnabled(bool enabled) {
    _isGaplessPlaybackEnabled = enabled;
    SharedPreferences.getInstance().then((prefs) => prefs.setBool('dsp_gapless', enabled));
  }

  @override
  bool get isReplayGainEnabled => _isReplayGainEnabled;

  @override
  void setReplayGainEnabled(bool enabled) {
    _isReplayGainEnabled = enabled;
    SharedPreferences.getInstance().then((prefs) => prefs.setBool('dsp_replay_gain', enabled));
  }
}
