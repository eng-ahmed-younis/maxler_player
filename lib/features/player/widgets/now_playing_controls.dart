import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class NowPlayingControls extends StatelessWidget {
  final bool isPlaying;
  final bool isShuffle;
  final bool isRepeat;
  final VoidCallback? onPlayPausePressed;
  final VoidCallback? onPreviousPressed;
  final VoidCallback? onNextPressed;
  final VoidCallback? onShuffleToggle;
  final VoidCallback? onRepeatToggle;

  const NowPlayingControls({
    super.key,
    this.isPlaying = true,
    this.isShuffle = true,
    this.isRepeat = true,
    this.onPlayPausePressed,
    this.onPreviousPressed,
    this.onNextPressed,
    this.onShuffleToggle,
    this.onRepeatToggle,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Shuffle
          IconButton(
            onPressed: onShuffleToggle,
            icon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: Icon(
                Icons.shuffle_rounded,
                key: ValueKey(isShuffle),
                color: isShuffle ? appColors.primaryGold : appColors.textSecondary,
                size: 22.sp,
              ),
            ),
          ),

          // Previous Track
          IconButton(
            onPressed: onPreviousPressed,
            icon: Icon(
              Icons.skip_previous_rounded,
              color: appColors.textPrimary,
              size: 32.sp,
            ),
          ),

          // Center Main Play / Pause Button with Smooth Animated Morphing
          GestureDetector(
            onTap: onPlayPausePressed,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 64.r,
              height: 64.r,
              decoration: BoxDecoration(
                color: appColors.primaryGold,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: appColors.primaryGold.withValues(alpha: isPlaying ? 0.45 : 0.25),
                    blurRadius: isPlaying ? 22 : 12,
                    spreadRadius: isPlaying ? 3 : 1,
                  ),
                ],
              ),
              child: Center(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  transitionBuilder: (child, animation) {
                    return ScaleTransition(
                      scale: animation,
                      child: FadeTransition(
                        opacity: animation,
                        child: child,
                      ),
                    );
                  },
                  child: Icon(
                    isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                    key: ValueKey(isPlaying),
                    color: appColors.onPrimary,
                    size: 34.sp,
                  ),
                ),
              ),
            ),
          ),

          // Next Track
          IconButton(
            onPressed: onNextPressed,
            icon: Icon(
              Icons.skip_next_rounded,
              color: appColors.textPrimary,
              size: 32.sp,
            ),
          ),

          // Repeat Mode
          IconButton(
            onPressed: onRepeatToggle,
            icon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: Icon(
                Icons.repeat_rounded,
                key: ValueKey(isRepeat),
                color: isRepeat ? appColors.primaryGold : appColors.textSecondary,
                size: 22.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
