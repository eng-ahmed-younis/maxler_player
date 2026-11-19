enum RadioPlaybackStatus {
  idle,
  connecting, // Opening a station's stream
  playing,
  buffering, // Playback is temporarily waiting for audio
  paused,
  failure,
}
