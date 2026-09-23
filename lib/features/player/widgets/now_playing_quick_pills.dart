import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class NowPlayingQuickPills extends StatelessWidget {
  final String eqPreset;
  final String sleepTimerText;
  final VoidCallback? onEqPressed;
  final VoidCallback? onTimerPressed;
  final VoidCallback? onLyricsPressed;

  const NowPlayingQuickPills({
    super.key,
    this.eqPreset = 'EQ Bass+',
    this.sleepTimerText = '30 min',
    this.onEqPressed,
    this.onTimerPressed,
    this.onLyricsPressed,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // EQ Preset Pill
          _buildPill(
            appColors: appColors,
            icon: Icons.bar_chart_rounded,
            label: eqPreset.isNotEmpty ? eqPreset : context.l10n.eqPreset,
            isHighlight: true,
            onTap: onEqPressed,
          ),
          SizedBox(width: 10.w),

          // Sleep Timer Pill
          _buildPill(
            appColors: appColors,
            icon: Icons.nightlight_round_outlined,
            label: sleepTimerText.isNotEmpty
                ? sleepTimerText
                : context.l10n.sleepTimer('30'),
            isHighlight: false,
            onTap: onTimerPressed,
          ),
          SizedBox(width: 10.w),

          // Lyrics Pill
          _buildPill(
            appColors: appColors,
            icon: Icons.subtitles_outlined,
            label: context.l10n.lyrics,
            isHighlight: true,
            onTap: onLyricsPressed,
          ),
        ],
      ),
    );
  }

  Widget _buildPill({
    required AppThemeColors appColors,
    required IconData icon,
    required String label,
    required bool isHighlight,
    VoidCallback? onTap,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(50.r),
        border: Border.all(
          color: isHighlight
              ? appColors.primaryGold.withValues(alpha: 0.6)
              : appColors.outline.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(50.r),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(50.r),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: isHighlight ? appColors.primaryGold : appColors.textSecondary,
                size: 16.sp,
              ),
              SizedBox(width: 6.w),
              Text(
                label,
                style: TextStyle(
                  color: isHighlight ? appColors.primaryGold : appColors.textPrimary,
                  fontSize: 12.sp,
                  fontWeight: AppFontWeight.semiBold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
