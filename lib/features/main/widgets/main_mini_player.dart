import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class MainMiniPlayer extends StatelessWidget {
  final bool hasActiveTrack;
  final bool isPlaying;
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
    this.title = 'Aura Nova',
    this.artist = 'Aura Nova',
    this.format = 'FLAC',
    this.audioSpec = '24-bit / 96kHz',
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
          color: const Color(0xFF1B1914),
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: appColors.primaryGold.withValues(alpha: 0.25),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.5),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16.r),
          child: hasActiveTrack
              ? _buildActiveTrackContent(context, appColors)
              : _buildReadyStateContent(context, appColors),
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
            border: Border.all(
              color: appColors.primaryGold,
              width: 1.5,
            ),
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
                    context.l10n.playerReady,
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
                context.l10n.selectTrackOrScan,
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
                      context.l10n.selectTrack,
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
        // Rotating Vinyl Disc Icon
        _RotatingVinylDisc(
          isPlaying: isPlaying,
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
                    context.l10n.onDeviceBadge,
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
                  text: '$title • $audioSpec',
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
                  if (isPlaying) ...[
                    SizedBox(width: 6.w),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.h),
                      decoration: BoxDecoration(
                        color: appColors.primaryGold.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      child: Text(
                        'PLAYING',
                        style: TextStyle(
                          color: appColors.primaryGold,
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.8,
                        ),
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
                color: Colors.black,
                size: 24.sp,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Rotating Vinyl Record Disc Icon for Mini Player
class _RotatingVinylDisc extends StatefulWidget {
  final bool isPlaying;
  final Color goldColor;
  final Color surfaceColor;

  const _RotatingVinylDisc({
    required this.isPlaying,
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
      duration: const Duration(seconds: 4),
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
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: widget.surfaceColor,
        border: Border.all(
          color: widget.goldColor,
          width: 1.5,
        ),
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
        child: Center(
          child: Icon(
            Icons.album_rounded,
            color: widget.goldColor,
            size: 28.sp,
          ),
        ),
      ),
    );
  }
}

/// Animated Equalizer Waveform Sound Bars Indicator
class AnimatedEqualizerBars extends StatefulWidget {
  final bool isPlaying;
  final Color color;
  final double height;

  const AnimatedEqualizerBars({
    super.key,
    required this.isPlaying,
    required this.color,
    this.height = 12.0,
  });

  @override
  State<AnimatedEqualizerBars> createState() => _AnimatedEqualizerBarsState();
}

class _AnimatedEqualizerBarsState extends State<AnimatedEqualizerBars>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );
    if (widget.isPlaying) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(AnimatedEqualizerBars oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying != oldWidget.isPlaying) {
      if (widget.isPlaying) {
        _controller.repeat(reverse: true);
      } else {
        _controller.stop();
        _controller.animateTo(0.2);
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final val = _controller.value;
        return SizedBox(
          height: widget.height,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _buildBar(0.3 + 0.7 * sin(val * pi * 1.5).abs()),
              SizedBox(width: 2.w),
              _buildBar(0.2 + 0.8 * cos(val * pi * 2.0).abs()),
              SizedBox(width: 2.w),
              _buildBar(0.4 + 0.6 * sin(val * pi * 2.5).abs()),
              SizedBox(width: 2.w),
              _buildBar(0.25 + 0.75 * cos(val * pi * 1.8).abs()),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBar(double factor) {
    final clampedFactor = factor.clamp(0.2, 1.0);
    return Container(
      width: 2.5.w,
      height: widget.height * clampedFactor,
      decoration: BoxDecoration(
        color: widget.isPlaying ? widget.color : widget.color.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(2.r),
      ),
    );
  }
}

/// Smooth Marquee Scrolling Widget for Playing Audio Title
class MarqueeText extends StatefulWidget {
  final String text;
  final TextStyle style;
  final bool isPlaying;

  const MarqueeText({
    super.key,
    required this.text,
    required this.style,
    this.isPlaying = false,
  });

  @override
  State<MarqueeText> createState() => _MarqueeTextState();
}

class _MarqueeTextState extends State<MarqueeText>
    with SingleTickerProviderStateMixin {
  late ScrollController _scrollController;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    if (widget.isPlaying) {
      _startScrolling();
    }
  }

  @override
  void didUpdateWidget(MarqueeText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying != oldWidget.isPlaying) {
      if (widget.isPlaying) {
        _startScrolling();
      } else {
        _stopScrolling();
      }
    }
  }

  void _startScrolling() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 40), (timer) {
      if (_scrollController.hasClients) {
        final maxScroll = _scrollController.position.maxScrollExtent;
        final currentScroll = _scrollController.offset;
        if (maxScroll <= 0) return;
        if (currentScroll >= maxScroll) {
          _scrollController.jumpTo(0.0);
        } else {
          _scrollController.jumpTo(currentScroll + 1.0);
        }
      }
    });
  }

  void _stopScrolling() {
    _timer?.cancel();
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0.0);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: _scrollController,
      scrollDirection: Axis.horizontal,
      physics: const NeverScrollableScrollPhysics(),
      child: Text(
        widget.text,
        style: widget.style,
        maxLines: 1,
      ),
    );
  }
}
