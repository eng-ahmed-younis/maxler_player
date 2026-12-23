import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:audio_service/audio_service.dart';
import 'package:just_audio/just_audio.dart';
import 'package:video_player/video_player.dart';
import 'package:maxler_player/core/service/media/helper/media_notification_image_helper.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';
import 'package:maxler_player/core/ui_models/radio/radio_station.dart';

enum ActiveMediaMode { audio, video, radio }

class AudioPlayerHandler extends BaseAudioHandler with SeekHandler {
  final AudioPlayer _player;

  ActiveMediaMode _activeMode = ActiveMediaMode.audio;
  VideoPlayerController? _videoController;
  LocalVideoFile? _videoFile;
  VoidCallback? _videoListener;
  DateTime? _lastVideoStateUpdate;

  AudioPlayer? _radioPlayer;
  RadioStation? _radioStation;
  StreamSubscription<PlayerState>? _radioPlayerStateSubscription;

  /// Callbacks triggered when next / previous action buttons are pressed on notification or lock screen.
  Future<void> Function()? onSkipToNext;
  Future<void> Function()? onSkipToPrevious;

  AudioPlayerHandler(this._player) {
    _initAudioListeners();
  }

  ActiveMediaMode get activeMode => _activeMode;
  LocalVideoFile? get activeVideoFile => _videoFile;
  RadioStation? get activeRadioStation => _radioStation;

  void _initAudioListeners() {
    // Broadcast duration updates
    _player.durationStream.listen((duration) {
      if (_activeMode != ActiveMediaMode.audio) return;
      if (duration != null && mediaItem.value != null) {
        mediaItem.add(mediaItem.value!.copyWith(duration: duration));
      }
    });

    // Broadcast position updates
    _player.positionStream.listen((position) {
      if (_activeMode != ActiveMediaMode.audio) return;
      final oldState = playbackState.value;
      playbackState.add(oldState.copyWith(
        updatePosition: position,
      ));
    });

    // Broadcast buffer updates
    _player.bufferedPositionStream.listen((bufferedPosition) {
      if (_activeMode != ActiveMediaMode.audio) return;
      final oldState = playbackState.value;
      playbackState.add(oldState.copyWith(
        bufferedPosition: bufferedPosition,
      ));
    });

    // Broadcast player state changes (playing, completed, processing state)
    _player.playerStateStream.listen((playerState) {
      if (_activeMode != ActiveMediaMode.audio) return;
      final playing = playerState.playing;
      final processingState = playerState.processingState;

      playbackState.add(playbackState.value.copyWith(
        controls: [
          MediaControl.skipToPrevious,
          if (playing) MediaControl.pause else MediaControl.play,
          MediaControl.stop,
          MediaControl.skipToNext,
        ],
        systemActions: const {
          MediaAction.seek,
          MediaAction.seekForward,
          MediaAction.seekBackward,
          MediaAction.skipToNext,
          MediaAction.skipToPrevious,
        },
        androidCompactActionIndices: const [0, 1, 3],
        playing: playing,
        processingState: _mapProcessingState(processingState),
        updatePosition: _player.position,
        bufferedPosition: _player.bufferedPosition,
        speed: _player.speed,
      ));
    });
  }

  AudioProcessingState _mapProcessingState(ProcessingState state) {
    switch (state) {
      case ProcessingState.idle:
        return AudioProcessingState.idle;
      case ProcessingState.loading:
        return AudioProcessingState.loading;
      case ProcessingState.buffering:
        return AudioProcessingState.buffering;
      case ProcessingState.ready:
        return AudioProcessingState.ready;
      case ProcessingState.completed:
        return AudioProcessingState.completed;
    }
  }

  /// Updates notification metadata and active playback mode for an Audio Track.
  Future<void> updateTrack(LocalAudioTrack track) async {
    _detachVideoControllerInternal();
    _detachRadioPlayerInternal();
    _activeMode = ActiveMediaMode.audio;

    final artUri = await MediaNotificationImageHelper.getAudioTrackArtworkUri(track);

    mediaItem.add(MediaItem(
      id: track.id.toString(),
      album: track.album,
      title: track.title,
      artist: track.artist,
      duration: Duration(milliseconds: track.durationMs),
      artUri: artUri,
    ));

    playbackState.add(playbackState.value.copyWith(
      controls: [
        MediaControl.skipToPrevious,
        _player.playing ? MediaControl.pause : MediaControl.play,
        MediaControl.stop,
        MediaControl.skipToNext,
      ],
      systemActions: const {
        MediaAction.seek,
        MediaAction.seekForward,
        MediaAction.seekBackward,
        MediaAction.skipToNext,
        MediaAction.skipToPrevious,
      },
      androidCompactActionIndices: const [0, 1, 3],
      playing: _player.playing,
      updatePosition: _player.position,
      bufferedPosition: _player.bufferedPosition,
      speed: _player.speed,
    ));
  }

  /// Attaches a Video Player Controller to synchronize video playback state and thumbnail notification.
  Future<void> attachVideoController({
    required LocalVideoFile videoFile,
    required VideoPlayerController controller,
  }) async {
    // 1. Pause audio player if currently playing
    if (_player.playing) {
      await _player.pause();
    }

    _detachVideoControllerInternal();
    _detachRadioPlayerInternal();

    _activeMode = ActiveMediaMode.video;
    _videoController = controller;
    _videoFile = videoFile;

    // 2. Resolve video thumbnail or fallback image
    final thumbnailUri = await MediaNotificationImageHelper.getVideoThumbnailUri(videoFile);

    final duration = controller.value.duration.inMilliseconds > 0
        ? controller.value.duration
        : Duration(milliseconds: videoFile.durationMs);

    mediaItem.add(MediaItem(
      id: videoFile.id,
      title: videoFile.title,
      artist: 'Maxler Video Vault • ${videoFile.resolution}',
      album: 'Video Playback',
      duration: duration,
      artUri: thumbnailUri,
    ));

    _updateVideoPlaybackState(force: true);

    // 3. Attach state listener to video player controller with update throttling
    _videoListener = () {
      if (_activeMode == ActiveMediaMode.video && _videoController == controller) {
        _updateVideoPlaybackState();
      }
    };
    controller.addListener(_videoListener!);
  }

  /// Detaches the currently attached Video Player Controller.
  void detachVideoController(VideoPlayerController controller) {
    if (_videoController == controller) {
      _detachVideoControllerInternal();
      if (_activeMode == ActiveMediaMode.video) {
        playbackState.add(playbackState.value.copyWith(
          playing: false,
          processingState: AudioProcessingState.idle,
        ));
      }
    }
  }

  void _detachVideoControllerInternal() {
    if (_videoController != null && _videoListener != null) {
      _videoController!.removeListener(_videoListener!);
    }
    _videoController = null;
    _videoFile = null;
    _videoListener = null;
    _lastVideoStateUpdate = null;
  }

  void _updateVideoPlaybackState({bool force = false}) {
    if (_videoController == null) return;

    final now = DateTime.now();
    final isPlaying = _videoController!.value.isPlaying;
    final isBuffering = _videoController!.value.isBuffering;

    // Throttle high-frequency video frame updates to avoid spamming notification channel (max once per 800ms unless playing state changed or forced)
    if (!force && _lastVideoStateUpdate != null) {
      final elapsed = now.difference(_lastVideoStateUpdate!).inMilliseconds;
      final prevPlaying = playbackState.value.playing;
      if (elapsed < 800 && prevPlaying == isPlaying) {
        return;
      }
    }
    _lastVideoStateUpdate = now;

    AudioProcessingState processingState = AudioProcessingState.ready;
    if (isBuffering) {
      processingState = AudioProcessingState.buffering;
    } else if (_videoController!.value.position >= _videoController!.value.duration &&
        _videoController!.value.duration > Duration.zero) {
      processingState = AudioProcessingState.completed;
    }

    final bufferedEnd = _videoController!.value.buffered.isNotEmpty
        ? _videoController!.value.buffered.last.end
        : Duration.zero;

    playbackState.add(playbackState.value.copyWith(
      controls: [
        MediaControl.skipToPrevious,
        isPlaying ? MediaControl.pause : MediaControl.play,
        MediaControl.stop,
        MediaControl.skipToNext,
      ],
      systemActions: const {
        MediaAction.seek,
        MediaAction.seekForward,
        MediaAction.seekBackward,
        MediaAction.skipToNext,
        MediaAction.skipToPrevious,
      },
      androidCompactActionIndices: const [0, 1, 3],
      playing: isPlaying,
      processingState: processingState,
      updatePosition: _videoController!.value.position,
      bufferedPosition: bufferedEnd,
      speed: _videoController!.value.playbackSpeed,
    ));
  }

  /// Attaches a Radio Station player to synchronize live radio playback state with media notifications.
  Future<void> attachRadioPlayer({
    required RadioStation station,
    required AudioPlayer radioPlayer,
  }) async {
    // 1. Pause local audio track player if currently playing
    if (_player.playing) {
      await _player.pause();
    }

    _detachVideoControllerInternal();
    _detachRadioPlayerInternal();

    _activeMode = ActiveMediaMode.radio;
    _radioPlayer = radioPlayer;
    _radioStation = station;

    final radioArtUri = await MediaNotificationImageHelper.getFallbackArtworkUri();

    mediaItem.add(MediaItem(
      id: station.id,
      title: station.name,
      artist: 'FM Radio • ${station.frequencyLabel} MHz',
      album: 'Live Digital Broadcast',
      artUri: radioArtUri,
    ));

    _updateRadioPlaybackState(radioPlayer.playerState);

    _radioPlayerStateSubscription = radioPlayer.playerStateStream.listen((playerState) {
      if (_activeMode == ActiveMediaMode.radio && _radioPlayer == radioPlayer) {
        _updateRadioPlaybackState(playerState);
      }
    });
  }

  void detachRadioPlayer() {
    _detachRadioPlayerInternal();
    if (_activeMode == ActiveMediaMode.radio) {
      playbackState.add(playbackState.value.copyWith(
        playing: false,
        processingState: AudioProcessingState.idle,
      ));
    }
  }

  void _detachRadioPlayerInternal() {
    _radioPlayerStateSubscription?.cancel();
    _radioPlayerStateSubscription = null;
    _radioPlayer = null;
    _radioStation = null;
  }

  void _updateRadioPlaybackState(PlayerState playerState) {
    if (_radioPlayer == null) return;

    final playing = playerState.playing;
    final processingState = _mapProcessingState(playerState.processingState);

    playbackState.add(playbackState.value.copyWith(
      controls: [
        MediaControl.skipToPrevious,
        playing ? MediaControl.pause : MediaControl.play,
        MediaControl.stop,
        MediaControl.skipToNext,
      ],
      systemActions: const {
        MediaAction.skipToNext,
        MediaAction.skipToPrevious,
      },
      androidCompactActionIndices: const [0, 1, 3],
      playing: playing,
      processingState: processingState,
      speed: 1.0,
    ));
  }

  @override
  Future<void> play() async {
    if (_activeMode == ActiveMediaMode.video && _videoController != null) {
      await _videoController!.play();
      _updateVideoPlaybackState(force: true);
    } else if (_activeMode == ActiveMediaMode.radio && _radioPlayer != null) {
      await _radioPlayer!.play();
    } else {
      await _player.play();
    }
  }

  @override
  Future<void> pause() async {
    if (_activeMode == ActiveMediaMode.video && _videoController != null) {
      await _videoController!.pause();
      _updateVideoPlaybackState(force: true);
    } else if (_activeMode == ActiveMediaMode.radio && _radioPlayer != null) {
      await _radioPlayer!.pause();
    } else {
      await _player.pause();
    }
  }

  @override
  Future<void> seek(Duration position) async {
    if (_activeMode == ActiveMediaMode.video && _videoController != null) {
      await _videoController!.seekTo(position);
      _updateVideoPlaybackState(force: true);
    } else if (_activeMode != ActiveMediaMode.radio) {
      await _player.seek(position);
    }
  }

  @override
  Future<void> stop() async {
    if (_activeMode == ActiveMediaMode.video && _videoController != null) {
      await _videoController!.pause();
      _updateVideoPlaybackState(force: true);
    } else if (_activeMode == ActiveMediaMode.radio && _radioPlayer != null) {
      await _radioPlayer!.pause();
    } else {
      await _player.stop();
    }
    await super.stop();
  }

  @override
  Future<void> skipToNext() async {
    if (_activeMode == ActiveMediaMode.video && _videoController != null) {
      // Seek forward 10 seconds for video playback
      final currentPos = _videoController!.value.position;
      final maxDur = _videoController!.value.duration;
      final target = currentPos + const Duration(seconds: 10);
      await seek(target > maxDur ? maxDur : target);
    } else {
      if (onSkipToNext != null) {
        await onSkipToNext!();
      }
    }
  }

  @override
  Future<void> skipToPrevious() async {
    if (_activeMode == ActiveMediaMode.video && _videoController != null) {
      // Seek backward 10 seconds for video playback
      final currentPos = _videoController!.value.position;
      final target = currentPos - const Duration(seconds: 10);
      await seek(target < Duration.zero ? Duration.zero : target);
    } else {
      if (onSkipToPrevious != null) {
        await onSkipToPrevious!();
      }
    }
  }
}
