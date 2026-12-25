import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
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
    this.isShuffle = false,
    this.isRepeat = false,
    this.onPlayPausePressed,
    this.onPreviousPressed,
    this.onNextPressed,
    this.onShuffleToggle,
    this.onRepeatToggle,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.currentLocalizations;
    final rtl = Directionality.of(context) == TextDirection.rtl;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Shuffle
          IconButton(
            tooltip: l10n.playerShuffle,
            onPressed: onShuffleToggle,
            icon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: Icon(
                Icons.shuffle_rounded,
                key: ValueKey(isShuffle),
                color: isShuffle
                    ? appColors.primaryGold
                    : appColors.textSecondary,
                size: 22.sp,
              ),
            ),
          ),

          // Previous Track
          IconButton(
            tooltip: l10n.playerPreviousTrack,
            onPressed: onPreviousPressed,
            icon: Icon(
              rtl ? Icons.skip_next_rounded : Icons.skip_previous_rounded,
              color: appColors.textPrimary,
              size: 32.sp,
            ),
          ),

          // Center Main Play / Pause Button with Smooth Animated Morphing
          Semantics(
            button: true,
            label: isPlaying ? l10n.playerPause : l10n.playTrack,
            child: GestureDetector(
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
                      color: appColors.primaryGold.withValues(alpha: 0.12),
                      blurRadius: 12,
                    ),
                  ],
                ),
                child: Center(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    transitionBuilder: (child, animation) {
                      return ScaleTransition(
                        scale: animation,
                        child: FadeTransition(opacity: animation, child: child),
                      );
                    },
                    child: Icon(
                      isPlaying
                          ? Icons.pause_rounded
                          : Icons.play_arrow_rounded,
                      key: ValueKey(isPlaying),
                      color: appColors.onPrimary,
                      size: 34.sp,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Next Track
          IconButton(
            tooltip: l10n.playerNextTrack,
            onPressed: onNextPressed,
            icon: Icon(
              rtl ? Icons.skip_previous_rounded : Icons.skip_next_rounded,
              color: appColors.textPrimary,
              size: 32.sp,
            ),
          ),

          // Repeat Mode
          IconButton(
            tooltip: l10n.playerRepeat,
            onPressed: onRepeatToggle,
            icon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: Icon(
                Icons.repeat_rounded,
                key: ValueKey(isRepeat),
                color: isRepeat
                    ? appColors.primaryGold
                    : appColors.textSecondary,
                size: 22.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
