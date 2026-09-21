import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'package:audio_session/audio_session.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:maxler_player/core/service/audio/api/audio_player_service.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';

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
  Future<void> playTrack(LocalAudioTrack track) async {
    try {
      await _ensureAudioSessionConfigured();
      _currentTrack = track;

      if (track.path.startsWith('content://') ||
          track.path.startsWith('http://') ||
          track.path.startsWith('https://')) {
        await _player.setAudioSource(AudioSource.uri(Uri.parse(track.path)));
      } else if (track.path.isNotEmpty) {
        final file = File(track.path);
        if (await file.exists()) {
          await _player.setAudioSource(AudioSource.uri(Uri.file(track.path)));
        } else {
          // Try parsing path as URI directly
          await _player.setAudioSource(
            AudioSource.uri(Uri.parse(track.path)),
          );
        }
      } else {
        // If path is empty, play 1kHz test tone
        final testFile = await _generate1kHzTestToneFile();
        await _player.setAudioSource(AudioSource.uri(Uri.file(testFile.path)));
      }

      await _player.play();
    } catch (e) {
      debugPrint('AudioPlayerServiceImpl: Error playing track ${track.title}: $e');
    }
  }

  @override
  Future<void> togglePlayPause() async {
    await _ensureAudioSessionConfigured();
    if (_player.playing &&
        _player.processingState != ProcessingState.completed) {
      await pause();
    } else {
      if (_player.processingState == ProcessingState.completed) {
        await _player.seek(Duration.zero);
      }
      await resume();
    }
  }

  @override
  Future<void> pause() async {
    await _player.pause();
  }

  @override
  Future<void> resume() async {
    await _ensureAudioSessionConfigured();
    if (_currentTrack != null) {
      if (_player.processingState == ProcessingState.completed) {
        await _player.seek(Duration.zero);
      }
      await _player.play();
    } else {
      // Play 1kHz test tone if no current track exists
      final testToneTrack = const LocalAudioTrack(
        id: 999,
        title: '1kHz Acoustic Frequency Test',
        artist: 'Maxler DSP',
        album: 'DAC Test Suite',
        durationMs: 3000,
        path: '',
        fileSize: 264644,
        fileFormat: 'wav',
      );
      await playTrack(testToneTrack);
    }
  }

  @override
  Future<void> stop() async {
    await _player.stop();
  }

  @override
  Future<void> seek(Duration position) async {
    await _player.seek(position);
  }

  @override
  Stream<double> get volumeStream => _player.volumeStream;

  @override
  double get volume => _player.volume;

  @override
  Future<void> setVolume(double volume) async {
    await _player.setVolume(volume.clamp(0.0, 1.0));
  }

  @override
  Stream<Duration?> get sleepTimerStream => _sleepTimerController.stream;

  @override
  Duration? get remainingSleepTime => _remainingSleepTime;

  @override
  void setSleepTimer(Duration? duration, {bool endOfTrack = false}) {
    _sleepTimer?.cancel();
    _sleepTimer = null;
    _sleepPlayerStateSub?.cancel();
    _sleepPlayerStateSub = null;
    _remainingSleepTime = duration;

    if (duration == null && !endOfTrack) {
      _remainingSleepTime = null;
      _sleepTimerController.add(null);
      return;
    }

    if (endOfTrack) {
      _sleepTimerController.add(const Duration(seconds: -1));
      _sleepPlayerStateSub = _player.playerStateStream.listen((state) async {
        if (state.processingState == ProcessingState.completed) {
          await pause();
          setSleepTimer(null);
        }
      });
      return;
    }

    if (duration != null) {
      _sleepTimerController.add(duration);
      _sleepTimer = Timer.periodic(const Duration(seconds: 1), (timer) async {
        if (_remainingSleepTime == null || _remainingSleepTime! <= Duration.zero) {
          timer.cancel();
          await pause();
          setSleepTimer(null);
        } else {
          _remainingSleepTime = _remainingSleepTime! - const Duration(seconds: 1);
          _sleepTimerController.add(_remainingSleepTime);
        }
      });
    }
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

  Future<File> _generate1kHzTestToneFile() async {
    final tempDir = await getTemporaryDirectory();
    final file = File('${tempDir.path}/maxler_1khz_test_tone.wav');
    if (!await file.exists()) {
      final wavBytes = _create1kHzWavBytes(durationSeconds: 4);
      await file.writeAsBytes(wavBytes);
    }
    return file;
  }

  Uint8List _create1kHzWavBytes({
    int durationSeconds = 4,
    int sampleRate = 44100,
  }) {
    final numSamples = sampleRate * durationSeconds;
    final dataSize = numSamples * 2;
    final fileSize = 36 + dataSize;

    final bytes = ByteData(44 + dataSize);

    // 'RIFF'
    bytes.setUint8(0, 0x52);
    bytes.setUint8(1, 0x49);
    bytes.setUint8(2, 0x46);
    bytes.setUint8(3, 0x46);
    bytes.setUint32(4, fileSize, Endian.little);
    // 'WAVE'
    bytes.setUint8(8, 0x57);
    bytes.setUint8(9, 0x41);
    bytes.setUint8(10, 0x56);
    bytes.setUint8(11, 0x45);
    // 'fmt '
    bytes.setUint8(12, 0x66);
    bytes.setUint8(13, 0x6D);
    bytes.setUint8(14, 0x74);
    bytes.setUint8(15, 0x20);
    bytes.setUint32(16, 16, Endian.little);
    bytes.setUint16(20, 1, Endian.little);
    bytes.setUint16(22, 1, Endian.little);
    bytes.setUint32(24, sampleRate, Endian.little);
    bytes.setUint32(28, sampleRate * 2, Endian.little);
    bytes.setUint16(32, 2, Endian.little);
    bytes.setUint16(34, 16, Endian.little);
    // 'data'
    bytes.setUint8(36, 0x64);
    bytes.setUint8(37, 0x61);
    bytes.setUint8(38, 0x74);
    bytes.setUint8(39, 0x61);
    bytes.setUint32(40, dataSize, Endian.little);

    const frequency = 1000.0;
    const amplitude = 28000;
    for (var i = 0; i < numSamples; i++) {
      final t = i / sampleRate;
      final sample = (amplitude * sin(2 * pi * frequency * t)).toInt();
      bytes.setInt16(44 + (i * 2), sample, Endian.little);
    }

    return bytes.buffer.asUint8List();
  }
}
