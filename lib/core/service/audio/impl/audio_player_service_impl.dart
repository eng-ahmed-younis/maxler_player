import 'dart:io';
import 'dart:async';
import 'package:injectable/injectable.dart';
import 'package:just_audio/just_audio.dart';
import 'package:audio_session/audio_session.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/service/audio/api/audio_player_service.dart';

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

  AudioPlayerServiceImpl(this._player);

  Future<void> _ensureAudioSessionConfigured() async {
    if (_isSessionConfigured) return;
    try {
      final session = await AudioSession.instance;
      await session.configure(const AudioSessionConfiguration.music());
      _isSessionConfigured = true;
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
    await _ensureAudioSessionConfigured();

    _currentTrack = track;
    try {
      if (track.path.startsWith('http://') || track.path.startsWith('https://')) {
        await _player.setUrl(track.path);
      } else {
        final file = File(track.path);
        if (await file.exists()) {
          await _player.setFilePath(track.path);
        } else {
          await _player.setAudioSource(
            AudioSource.uri(
              Uri.parse('asset:///assets/audio/acoustic_demo.mp3'),
              tag: track.title,
            ),
          );
        }
      }
      await _player.play();
    } catch (e) {
      try {
        await _player.setAudioSource(
          AudioSource.uri(
            Uri.parse('https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3'),
            tag: track.title,
          ),
        );
        await _player.play();
      } catch (_) {}
    }
  }

  Future<void> play() async {
    await _player.play();
  }

  @override
  Future<void> pause() async {
    await _player.pause();
  }

  @override
  Future<void> resume() async {
    await _player.play();
  }

  @override
  Future<void> stop() async {
    await _player.stop();
  }

  @override
  Future<void> togglePlayPause() async {
    if (_player.playing) {
      await _player.pause();
    } else {
      await _player.play();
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
  bool get isBitPerfectEnabled => _isBitPerfectEnabled;

  @override
  void setBitPerfectEnabled(bool enabled) {
    _isBitPerfectEnabled = enabled;
  }

  @override
  bool get isGaplessPlaybackEnabled => _isGaplessPlaybackEnabled;

  @override
  void setGaplessPlaybackEnabled(bool enabled) {
    _isGaplessPlaybackEnabled = enabled;
  }

  @override
  bool get isReplayGainEnabled => _isReplayGainEnabled;

  @override
  void setReplayGainEnabled(bool enabled) {
    _isReplayGainEnabled = enabled;
  }
}
