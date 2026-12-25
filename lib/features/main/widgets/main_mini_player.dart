import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/widgets/audio_track_artwork.dart';
import 'package:maxler_player/core/service/audio/api/audio_player_service.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/widgets/animated_equalizer_bars.dart';
import 'package:maxler_player/core/widgets/marquee_text.dart';

class MainMiniPlayer extends StatelessWidget {
  final bool hasActiveTrack;
  final bool isPlaying;
  final LocalAudioTrack? activeTrack;
  final String title;
  final String artist;
  final String format;
  final String audioSpec;
  final VoidCallback? onTap;
  final VoidCallback? onPlayPausePressed;
  final VoidCallback? onSelectTrackPressed;

  const MainMiniPlayer({
    super.key,
    this.hasActiveTrack = false,
    this.isPlaying = false,
    this.activeTrack,
    this.title = 'Aura Nova',
    this.artist = 'Aura Nova',
    this.format = '',
    this.audioSpec = '',
    this.onTap,
    this.onPlayPausePressed,
    this.onSelectTrackPressed,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: appColors.miniPlayerBackground,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: appColors.goldAccent.withValues(alpha: 0.25),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16.r),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            transitionBuilder: (child, animation) =>
                FadeTransition(opacity: animation, child: child),
            child: hasActiveTrack
                ? KeyedSubtree(
                    key: const ValueKey('active_track_content'),
                    child: _buildActiveTrackContent(context, appColors),
                  )
                : KeyedSubtree(
                    key: const ValueKey('ready_state_content'),
                    child: _buildReadyStateContent(context, appColors),
                  ),
          ),
        ),
      ),
    );
  }

  /// 1. Ready State ("● Player Ready" | "Select a track or scan storage" | [Select Track])
  Widget _buildReadyStateContent(
    BuildContext context,
    AppThemeColors appColors,
  ) {
    return Row(
      children: [
        // Equalizer Emblem Icon Box
        Container(
          width: 44.r,
          height: 44.r,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: appColors.surfaceContainer,
            border: Border.all(color: appColors.primaryGold, width: 1.5),
          ),
          child: Center(
            child: Icon(
              Icons.graphic_eq_rounded,
              color: appColors.primaryGold,
              size: 24.sp,
            ),
          ),
        ),
        SizedBox(width: 12.w),

        // Text Info: "● Player Ready" and "Select a track or scan storage"
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Container(
                    width: 7.r,
                    height: 7.r,
                    decoration: BoxDecoration(
                      color: appColors.primaryGold,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: appColors.primaryGold.withValues(alpha: 0.6),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    context.currentLocalizations.playerReady,
                    style: TextStyle(
                      color: appColors.textPrimary,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.2,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 3.h),
              Text(
                context.currentLocalizations.selectTrackOrScan,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: appColors.textSecondary,
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 8.w),

        // Action Button: Select Track
        Container(
          height: 36.h,
          decoration: BoxDecoration(
            color: appColors.primaryGold.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(18.r),
            border: Border.all(
              color: appColors.primaryGold.withValues(alpha: 0.4),
              width: 1,
            ),
          ),
          child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(18.r),
            child: InkWell(
              onTap: onSelectTrackPressed ?? onTap,
              borderRadius: BorderRadius.circular(18.r),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.folder_open_rounded,
                      color: appColors.primaryGold,
                      size: 16.sp,
                    ),
                    SizedBox(width: 6.w),
                    Text(
                      context.currentLocalizations.selectTrack,
                      style: TextStyle(
                        color: appColors.primaryGold,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// 2. Active Playing Track State with Marquee Title, Equalizer Indicator & Play/Pause Button
  Widget _buildActiveTrackContent(
    BuildContext context,
    AppThemeColors appColors,
  ) {
    return Row(
      children: [
        // Rotating Vinyl Disc Icon or Track Artwork
        _RotatingVinylDisc(
          isPlaying: isPlaying,
          activeTrack: activeTrack,
          goldColor: appColors.primaryGold,
          surfaceColor: appColors.surfaceContainer,
        ),
        SizedBox(width: 12.w),

        // Title (Marquee) and Specs
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.verified_rounded,
                    color: appColors.primaryGold,
                    size: 12.sp,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    context.currentLocalizations.onDeviceBadge,
                    style: TextStyle(
                      color: appColors.primaryGold,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.8,
                    ),
                  ),
                  SizedBox(width: 8.w),

                  // Audio Equalizer Waveform Jumping Bars Indicator when playing!
                  AnimatedEqualizerBars(
                    isPlaying: isPlaying,
                    color: appColors.primaryGold,
                    height: 12.h,
                  ),
                ],
              ),
              SizedBox(height: 2.h),
              SizedBox(
                height: 20.h,
                child: MarqueeText(
                  text: audioSpec.isEmpty || audioSpec.toUpperCase() == format.toUpperCase()
                      ? title
                      : '$title • $audioSpec',
                  isPlaying: isPlaying,
                  style: TextStyle(
                    color: appColors.textPrimary,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(height: 2.h),
              Row(
                children: [
                  Text(
                    format,
                    style: TextStyle(
                      color: appColors.textSecondary,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (serviceLocator.isRegistered<AudioPlayerService>()) ...[
                    SizedBox(width: 6.w),
                    Flexible(
                      child: _MiniPlaybackTime(
                        key: ValueKey(activeTrack?.path),
                        player: serviceLocator<AudioPlayerService>(),
                        track: activeTrack,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
        SizedBox(width: 8.w),

        // Play / Pause Circle Action Button
        GestureDetector(
          onTap: onPlayPausePressed,
          child: Container(
            width: 38.r,
            height: 38.r,
            decoration: BoxDecoration(
              color: appColors.primaryGold,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: appColors.primaryGold.withValues(alpha: 0.3),
                  blurRadius: 8,
                ),
              ],
            ),
            child: Center(
              child: Icon(
                isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                color: appColors.onPrimary,
                size: 24.sp,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _MiniPlaybackTime extends StatefulWidget {
  const _MiniPlaybackTime({
    super.key,
    required this.player,
    required this.track,
  });

  final AudioPlayerService player;
  final LocalAudioTrack? track;

  @override
  State<_MiniPlaybackTime> createState() => _MiniPlaybackTimeState();
}

class _MiniPlaybackTimeState extends State<_MiniPlaybackTime> {
  late Stream<int> _positionSeconds;

  @override
  void initState() {
    super.initState();
    _listenToPosition();
  }

  @override
  void didUpdateWidget(covariant _MiniPlaybackTime oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.player != widget.player) _listenToPosition();
  }

  void _listenToPosition() {
    _positionSeconds = widget.player.positionStream
        .map((position) => position.inSeconds)
        .distinct();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<Duration?>(
      stream: widget.player.durationStream,
      builder: (context, duration) => StreamBuilder<int>(
        stream: _positionSeconds,
        builder: (context, position) {
          final isCurrentTrack = widget.player.currentTrack == widget.track;
          final elapsed = isCurrentTrack ? position.data ?? 0 : 0;
          final total = isCurrentTrack ? duration.data?.inSeconds : null;
          final fallback = (widget.track?.durationMs ?? 0) ~/ 1000;
          final seconds = total != null && total > 0 ? total : fallback;
          return Text(
            seconds > 0
                ? '${_format(elapsed)} / ${_format(seconds)}'
                : _format(elapsed),
            textDirection: TextDirection.ltr,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: context.appColors.textSecondary,
              fontSize: 10.sp,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          );
        },
      ),
    );
  }

  String _format(int seconds) {
    final hours = seconds ~/ 3600;
    final minutes = (seconds ~/ 60) % 60;
    final remainder = (seconds % 60).toString().padLeft(2, '0');
    return hours > 0
        ? '$hours:${minutes.toString().padLeft(2, '0')}:$remainder'
        : '$minutes:$remainder';
  }
}

/// Rotating Vinyl Record Disc Icon or Artwork Thumbnail for Mini Player
class _RotatingVinylDisc extends StatefulWidget {
  final bool isPlaying;
  final LocalAudioTrack? activeTrack;
  final Color goldColor;
  final Color surfaceColor;

  const _RotatingVinylDisc({
    required this.isPlaying,
    this.activeTrack,
    required this.goldColor,
    required this.surfaceColor,
  });

  @override
  State<_RotatingVinylDisc> createState() => _RotatingVinylDiscState();
}

class _RotatingVinylDiscState extends State<_RotatingVinylDisc>
    with SingleTickerProviderStateMixin {
  late AnimationController _rotationController;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    );
    if (widget.isPlaying) {
      _rotationController.repeat();
    }
  }

  @override
  void didUpdateWidget(_RotatingVinylDisc oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying != oldWidget.isPlaying) {
      if (widget.isPlaying) {
        _rotationController.repeat();
      } else {
        _rotationController.stop();
      }
    }
  }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44.r,
      height: 44.r,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: widget.surfaceColor,
        border: Border.all(color: widget.goldColor, width: 1.5),
        boxShadow: widget.isPlaying
            ? [
                BoxShadow(
                  color: widget.goldColor.withValues(alpha: 0.3),
                  blurRadius: 10,
                  spreadRadius: 1,
                ),
              ]
            : null,
      ),
      child: RotationTransition(
        turns: _rotationController,
        child: ClipOval(
          child: AudioTrackArtwork(
            track: widget.activeTrack,
            size: 44.r,
            placeholder: Icon(
              Icons.album_rounded,
              color: widget.goldColor,
              size: 28.sp,
            ),
          ),
        ),
      ),
    );
  }
}
