import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class NowPlayingProgressBar extends StatelessWidget {
  final double currentPositionMs;
  final double totalDurationMs;
  final ValueChanged<double>? onSeek;

  const NowPlayingProgressBar({
    super.key,
    this.currentPositionMs = 0.0,
    this.totalDurationMs = 242000,
    this.onSeek,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    final progress = totalDurationMs > 0
        ? (currentPositionMs / totalDurationMs).clamp(0.0, 1.0)
        : 0.0;

    final remainingMs = (totalDurationMs - currentPositionMs).clamp(0.0, double.infinity);

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
        child: Column(
          children: [
            // Slider
            SliderTheme(
              data: SliderThemeData(
                trackHeight: 4.h,
                activeTrackColor: appColors.primaryGold,
                inactiveTrackColor: appColors.surfaceContainerHigh,
                thumbColor: appColors.primaryGold,
                thumbShape: RoundSliderThumbShape(enabledThumbRadius: 7.r),
                overlayColor: appColors.primaryGold.withValues(alpha: 0.2),
                overlayShape: RoundSliderOverlayShape(overlayRadius: 16.r),
              ),
              child: Slider(
                value: progress,
                onChanged: (val) {
                  onSeek?.call(val * totalDurationMs);
                },
              ),
            ),

            // Time Labels Row
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _formatTime(currentPositionMs),
                    style: TextStyle(
                      color: appColors.textSecondary,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '-${_formatTime(remainingMs)}',
                    style: TextStyle(
                      color: appColors.textSecondary,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatTime(double milliseconds) {
    final duration = Duration(milliseconds: milliseconds.round());
    final minutes = duration.inMinutes.remainder(60).toString();
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    final hours = duration.inHours;
    if (hours > 0) {
      return '$hours:$minutes:$seconds';
    }
    return '$minutes:$seconds';
  }
}
