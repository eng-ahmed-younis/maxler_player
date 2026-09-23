import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class SmartCratesSection extends StatelessWidget {
  final ValueChanged<String>? onCrateTap;

  const SmartCratesSection({
    super.key,
    this.onCrateTap,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header Title Row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(
                  Icons.auto_awesome_rounded,
                  color: appColors.primaryGold,
                  size: 18.sp,
                ),
                SizedBox(width: 6.w),
                Text(
                  context.l10n.smartCrates,
                  style: TextStyle(
                    color: appColors.textPrimary,
                    fontSize: 18.sp,
                    fontWeight: AppFontWeight.bold,
                    letterSpacing: -0.3,
                  ),
                ),
              ],
            ),
            Text(
              context.l10n.onDeviceUpper,
              style: TextStyle(
                color: appColors.textSecondary,
                fontSize: 10.sp,
                fontWeight: AppFontWeight.extraBold,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),

        // 2x2 Grid of Smart Crates
        Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: _buildSmartCrateCard(
                    appColors: appColors,
                    icon: Icons.favorite_rounded,
                    title: context.l10n.favorites,
                    subtitle: context.l10n.favoritesCountSpec('128'),
                    topRightWidget: Icon(
                      Icons.play_circle_outline_rounded,
                      color: appColors.textSecondary,
                      size: 22.sp,
                    ),
                    onTap: () => onCrateTap?.call('favorites'),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: _buildSmartCrateCard(
                    appColors: appColors,
                    icon: Icons.bolt_rounded,
                    title: context.l10n.recentlyAdded,
                    subtitle: context.l10n.recentlyAddedCountSpec('45'),
                    topRightWidget: Icon(
                      Icons.play_circle_outline_rounded,
                      color: appColors.textSecondary,
                      size: 22.sp,
                    ),
                    onTap: () => onCrateTap?.call('recently_added'),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            Row(
              children: [
                Expanded(
                  child: _buildSmartCrateCard(
                    appColors: appColors,
                    icon: Icons.local_fire_department_rounded,
                    title: context.l10n.mostPlayed,
                    subtitle: context.l10n.mostPlayedCountSpec('64'),
                    topRightWidget: Icon(
                      Icons.play_circle_outline_rounded,
                      color: appColors.textSecondary,
                      size: 22.sp,
                    ),
                    onTap: () => onCrateTap?.call('most_played'),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: _buildSmartCrateCard(
                    appColors: appColors,
                    icon: Icons.graphic_eq_rounded,
                    title: context.l10n.hiResLossless,
                    subtitle: context.l10n.hiResLosslessCountSpec('88'),
                    topRightWidget: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 6.w,
                        vertical: 2.h,
                      ),
                      decoration: BoxDecoration(
                        color: appColors.primaryGold.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      child: Text(
                        'FLAC',
                        style: TextStyle(
                          color: appColors.primaryGold,
                          fontSize: 9.sp,
                          fontWeight: AppFontWeight.extraBold,
                        ),
                      ),
                    ),
                    onTap: () => onCrateTap?.call('hi_res'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSmartCrateCard({
    required AppThemeColors appColors,
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget topRightWidget,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(14.r),
        decoration: BoxDecoration(
          color: appColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: appColors.outline.withValues(alpha: 0.12),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 38.r,
                  height: 38.r,
                  decoration: BoxDecoration(
                    color: appColors.surfaceContainer,
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(
                      color: appColors.primaryGold.withValues(alpha: 0.25),
                      width: 1,
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      icon,
                      color: appColors.primaryGold,
                      size: 20.sp,
                    ),
                  ),
                ),
                topRightWidget,
              ],
            ),
            SizedBox(height: 14.h),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: appColors.textPrimary,
                fontSize: 14.sp,
                fontWeight: AppFontWeight.bold,
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: appColors.textSecondary,
                fontSize: 11.sp,
                fontWeight: AppFontWeight.regular,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
