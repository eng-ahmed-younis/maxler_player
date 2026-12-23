import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:just_audio/just_audio.dart';
import 'package:maxler_player/core/service/audio/api/audio_player_service.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/widgets/animated_equalizer_bars.dart';
import 'package:maxler_player/core/widgets/bouncy_pressable.dart';
import 'package:maxler_player/core/widgets/pulsing_glow_container.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/model/online_track.dart';

class OnlineTrackPlayerSheet extends StatefulWidget {
  final OnlineTrack track;

  const OnlineTrackPlayerSheet({
    super.key,
    required this.track,
  });

  static Future<void> show(BuildContext context, OnlineTrack track) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => OnlineTrackPlayerSheet(track: track),
    );
  }

  @override
  State<OnlineTrackPlayerSheet> createState() => _OnlineTrackPlayerSheetState();
}

class _OnlineTrackPlayerSheetState extends State<OnlineTrackPlayerSheet>
    with SingleTickerProviderStateMixin {
  late final AudioPlayerService _audioPlayerService;
  late final AnimationController _rotationController;

  StreamSubscription<PlayerState>? _playerStateSub;
  StreamSubscription<Duration>? _positionSub;
  StreamSubscription<Duration?>? _durationSub;

  bool _isPlaying = false;
  bool _isFavorite = false;
  Duration _position = Duration.zero;
  Duration _duration = const Duration(seconds: 222);

  @override
  void initState() {
    super.initState();
    _audioPlayerService = serviceLocator<AudioPlayerService>();
    _isPlaying = _audioPlayerService.isPlaying;

    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    );

    if (_isPlaying) {
      _rotationController.repeat();
    }

    _playerStateSub = _audioPlayerService.playerStateStream.listen((state) {
      _updatePlayState(state.playing);
    });

    _positionSub = _audioPlayerService.positionStream.listen((pos) {
      if (mounted) {
        setState(() {
          _position = pos;
        });
      }
    });

    _durationSub = _audioPlayerService.durationStream.listen((dur) {
      if (mounted && dur != null) {
        setState(() {
          _duration = dur;
        });
      }
    });
  }

  void _updatePlayState(bool playing) {
    if (mounted) {
      setState(() {
        _isPlaying = playing;
      });
      if (playing) {
        if (!_rotationController.isAnimating) {
          _rotationController.repeat();
        }
      } else {
        _rotationController.stop();
      }
    }
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _playerStateSub?.cancel();
    _positionSub?.cancel();
    _durationSub?.cancel();
    super.dispose();
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.currentLocalizations;
    final track = widget.track;

    final maxSeconds = _duration.inSeconds > 0 ? _duration.inSeconds.toDouble() : 1.0;
    final currentSeconds = _position.inSeconds.toDouble().clamp(0.0, maxSeconds);

    return Container(
      padding: EdgeInsets.fromLTRB(24.w, 18.h, 24.w, 40.h),
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32.r)),
        border: Border.all(
          color: appColors.primaryGold.withValues(alpha: 0.35),
          width: 1.4,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.55),
            blurRadius: 36,
            spreadRadius: 4,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag Handle
          Container(
            width: 48.w,
            height: 5.h,
            decoration: BoxDecoration(
              color: appColors.outline.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(3.r),
            ),
          ),
          SizedBox(height: 20.h),

          // Header Row: Quality Pill & Online Badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: appColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: appColors.primaryGold.withValues(alpha: 0.35),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.graphic_eq_rounded, color: appColors.primaryGold, size: 17.sp),
                    SizedBox(width: 6.w),
                    Text(
                      '320kbps • HQ Stream',
                      style: TextStyle(
                        color: appColors.primaryGold,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: appColors.primaryGold.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(
                    color: appColors.primaryGold.withValues(alpha: 0.4),
                    width: 1.2,
                  ),
                ),
                child: Text(
                  l10n.onlineBadge,
                  style: TextStyle(
                    color: appColors.primaryGold,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 26.h),

          // Rotating Vinyl Disc Artwork with Pulsing Glow Container
          PulsingGlowContainer(
            glowColor: appColors.primaryGold,
            maxBlurRadius: _isPlaying ? 26.0 : 8.0,
            borderRadius: BorderRadius.circular(100.r),
            child: RotationTransition(
              turns: _rotationController,
              child: Container(
                width: 180.r,
                height: 180.r,
                decoration: BoxDecoration(
                  color: appColors.surfaceContainer,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: appColors.primaryGold.withValues(alpha: 0.65),
                    width: 3,
                  ),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    ClipOval(
                      child: track.artworkUrl != null
                          ? Image.network(
                              track.artworkUrl!,
                              width: 180.r,
                              height: 180.r,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => Icon(
                                Icons.music_note_rounded,
                                color: appColors.primaryGold,
                                size: 80.sp,
                              ),
                            )
                          : Icon(
                              Icons.music_note_rounded,
                              color: appColors.primaryGold,
                              size: 80.sp,
                            ),
                    ),
                    // Center Vinyl Cap
                    Container(
                      width: 32.r,
                      height: 32.r,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: appColors.primaryGold,
                          width: 2.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: 26.h),

          // Animated Live Soundwave Equalizer Spectrum
          AnimatedEqualizerBars(
            isPlaying: _isPlaying,
            color: appColors.primaryGold,
            height: 26.h,
            barCount: 14,
            barWidth: 3.5.w,
            spacing: 3.5.w,
          ),
          SizedBox(height: 20.h),

          // Title & Artist Info
          Text(
            track.title,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: appColors.textPrimary,
              fontSize: 24.sp,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.3,
            ),
          ),
          SizedBox(height: 6.h),

          Text(
            track.artistName,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: appColors.textSecondary,
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 26.h),

          // Progress Slider & Timestamps
          Directionality(
            textDirection: TextDirection.ltr,
            child: Column(
              children: [
                SliderTheme(
                  data: SliderThemeData(
                    activeTrackColor: appColors.primaryGold,
                    inactiveTrackColor: appColors.outline.withValues(alpha: 0.25),
                    thumbColor: appColors.primaryGold,
                    overlayColor: appColors.primaryGold.withValues(alpha: 0.2),
                    trackHeight: 5.5.h,
                    thumbShape: RoundSliderThumbShape(enabledThumbRadius: 8.5.r),
                  ),
                  child: Slider(
                    value: currentSeconds,
                    min: 0.0,
                    max: maxSeconds,
                    onChanged: (val) {
                      _audioPlayerService.seek(Duration(seconds: val.toInt()));
                    },
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _formatDuration(_position),
                        style: TextStyle(
                          color: appColors.textSecondary,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        _formatDuration(_duration),
                        style: TextStyle(
                          color: appColors.textSecondary,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 24.h),

          // Interactive Controls Row with Enhanced Bouncy Buttons & Icons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Favorite Heart Button
              BouncyPressable(
                onTap: () {
                  setState(() {
                    _isFavorite = !_isFavorite;
                  });
                },
                child: Container(
                  width: 52.r,
                  height: 52.r,
                  decoration: BoxDecoration(
                    color: appColors.surfaceContainer,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: _isFavorite
                          ? appColors.primaryGold
                          : appColors.outline.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Icon(
                    _isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                    color: _isFavorite ? appColors.primaryGold : appColors.textSecondary,
                    size: 26.sp,
                  ),
                ),
              ),

              // Previous Track
              BouncyPressable(
                onTap: () {
                  _audioPlayerService.seek(Duration.zero);
                },
                child: Container(
                  width: 58.r,
                  height: 58.r,
                  decoration: BoxDecoration(
                    color: appColors.surfaceContainer,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: appColors.outline.withValues(alpha: 0.25),
                    ),
                  ),
                  child: Icon(
                    Icons.skip_previous_rounded,
                    color: appColors.textPrimary,
                    size: 32.sp,
                  ),
                ),
              ),

              // Play / Pause Main Bouncy Action Button
              BouncyPressable(
                onTap: () async {
                  await _audioPlayerService.togglePlayPause();
                  _updatePlayState(_audioPlayerService.isPlaying);
                },
                shrinkScale: 0.9,
                child: Container(
                  width: 76.r,
                  height: 76.r,
                  decoration: BoxDecoration(
                    color: appColors.primaryGold,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: appColors.primaryGold.withValues(alpha: 0.5),
                        blurRadius: 22,
                        spreadRadius: 4,
                      ),
                    ],
                  ),
                  child: Icon(
                    _isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                    color: Colors.black,
                    size: 46.sp,
                  ),
                ),
              ),

              // Stop
              BouncyPressable(
                onTap: () async {
                  await _audioPlayerService.stop();
                  _updatePlayState(false);
                },
                child: Container(
                  width: 58.r,
                  height: 58.r,
                  decoration: BoxDecoration(
                    color: appColors.surfaceContainer,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: appColors.outline.withValues(alpha: 0.25),
                    ),
                  ),
                  child: Icon(
                    Icons.stop_rounded,
                    color: appColors.textPrimary,
                    size: 32.sp,
                  ),
                ),
              ),

              // Dismiss / Close Button
              BouncyPressable(
                onTap: () => Navigator.of(context).pop(),
                child: Container(
                  width: 52.r,
                  height: 52.r,
                  decoration: BoxDecoration(
                    color: appColors.surfaceContainer,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: appColors.outline.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: appColors.textSecondary,
                    size: 32.sp,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
