import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class NowPlayingQuickPills extends StatelessWidget {
  final String eqPreset;
  final String sleepTimerText;
  final String speedText;
  final VoidCallback? onEqPressed;
  final VoidCallback? onTimerPressed;
  final VoidCallback? onSpeedPressed;
  final VoidCallback? onLyricsPressed;

  const NowPlayingQuickPills({
    super.key,
    this.eqPreset = 'EQ Bass+',
    this.sleepTimerText = '30 min',
    this.speedText = '1.0x',
    this.onEqPressed,
    this.onTimerPressed,
    this.onSpeedPressed,
    this.onLyricsPressed,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Playback Speed Pill
            _buildPill(
              appColors: appColors,
              icon: Icons.speed_rounded,
              label: speedText.isNotEmpty ? speedText : '1.0x',
              onTap: onSpeedPressed,
            ),
            SizedBox(width: 8.w),

            // EQ Preset Pill
            _buildPill(
              appColors: appColors,
              icon: Icons.bar_chart_rounded,
              label: eqPreset.isNotEmpty ? eqPreset : context.currentLocalizations.eqPreset,
              onTap: onEqPressed,
            ),
            SizedBox(width: 8.w),

            // Sleep Timer Pill
            _buildPill(
              appColors: appColors,
              icon: Icons.nightlight_round_outlined,
              label: sleepTimerText.isNotEmpty
                  ? sleepTimerText
                  : context.currentLocalizations.sleepTimer('30'),
              onTap: onTimerPressed,
            ),
            SizedBox(width: 8.w),

            // Lyrics Pill
            _buildPill(
              appColors: appColors,
              icon: Icons.subtitles_outlined,
              label: context.currentLocalizations.lyrics,
              onTap: onLyricsPressed,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPill({
    required AppThemeColors appColors,
    required IconData icon,
    required String label,
    VoidCallback? onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(50.r),
        border: Border.all(
          color: appColors.outline.withValues(alpha: 0.15),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(50.r),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(50.r),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  color: appColors.textSecondary,
                  size: 15.sp,
                ),
                SizedBox(width: 5.w),
                Text(
                  label,
                  style: TextStyle(
                    color: appColors.textPrimary,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
