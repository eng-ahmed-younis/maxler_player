import 'package:just_audio/just_audio.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';

abstract class AudioPlayerService {
  /// Stream of player state (playing, paused, completed, buffering)
  Stream<PlayerState> get playerStateStream;

  /// Stream of current playback position
  Stream<Duration> get positionStream;

  /// Stream of total track duration
  Stream<Duration?> get durationStream;

  /// Currently playing audio track
  LocalAudioTrack? get currentTrack;

  /// Whether audio is currently playing
  bool get isPlaying;

  /// Plays the specified local audio track
  Future<void> playTrack(LocalAudioTrack track);

  /// Toggles play / pause
  Future<void> togglePlayPause();

  /// Pauses current audio playback
  Future<void> pause();

  /// Resumes paused audio playback
  Future<void> resume();

  /// Stops audio playback
  Future<void> stop();

  /// Seeks to specified position
  Future<void> seek(Duration position);

  /// Stream of player volume (0.0 to 1.0)
  Stream<double> get volumeStream;

  /// Current volume level (0.0 to 1.0)
  double get volume;

  /// Sets audio volume (0.0 to 1.0)
  Future<void> setVolume(double volume);

  /// Shuffle mode setting and stream
  bool get isShuffleModeEnabled;
  Future<void> setShuffleModeEnabled(bool enabled);

  /// Loop mode setting and stream
  LoopMode get loopMode;
  Future<void> setLoopMode(LoopMode loopMode);

  /// Stream of current playback speed (e.g. 0.5, 0.75, 1.0, 1.25, 1.5, 1.75, 2.0, 2.5, 3.0)
  Stream<double> get speedStream;

  /// Current playback speed (default 1.0)
  double get speed;

  /// Sets audio playback speed (e.g. 0.5x, 0.75x, 1.0x, 1.25x, 1.5x, 1.75x, 2.0x, 2.5x, 3.0x)
  Future<void> setSpeed(double speed);

  /// Sets a sleep timer to pause playback after duration or end of track
  void setSleepTimer(Duration? duration, {bool endOfTrack = false});

  /// Remaining sleep timer duration if active
  Duration? get remainingSleepTime;

  /// Stream of remaining sleep timer duration
  Stream<Duration?> get sleepTimerStream;

  /// Bit-perfect audio output setting
  bool get isBitPerfectEnabled;
  void setBitPerfectEnabled(bool enabled);

  /// Gapless playback setting
  bool get isGaplessPlaybackEnabled;
  void setGaplessPlaybackEnabled(bool enabled);

  /// Replay gain normalization setting
  bool get isReplayGainEnabled;
  void setReplayGainEnabled(bool enabled);
}
