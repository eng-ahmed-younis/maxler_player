import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/helpers/helpers.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/rtl_context_extension.dart';
import 'package:maxler_player/core/theme/maxler_typography.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class AboutQuickActions extends StatelessWidget {
  final AppThemeColors appColors;
  final ValueChanged<String> onActionTap;

  const AboutQuickActions({
    super.key,
    required this.appColors,
    required this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    final isRtl = context.isRtl;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Text(
            'COMMUNITY & SUPPORT',
            style: MaxlerTypography.bodyRegular14(appColors.primaryGold).copyWith(
              fontWeight: AppFontWeight.extraBold,
              letterSpacing: 1.4,
            ),
          ),
        ),
        verticalSpacing(14),
        Container(
          decoration: BoxDecoration(
            color: appColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(
              color: appColors.outline.withValues(alpha: 0.15),
              width: 1.2,
            ),
          ),
          child: Column(
            children: [
              _buildTile(
                context: context,
                isRtl: isRtl,
                icon: Icons.star_outline_rounded,
                title: 'Rate & Review Maxler Player',
                subtitle: 'Support acoustic development on App Store',
                onTap: () => onActionTap('https://maxler.app/rate'),
              ),
              _buildDivider(),
              _buildTile(
                context: context,
                isRtl: isRtl,
                icon: Icons.bug_report_outlined,
                title: 'Report an Issue / Feedback',
                subtitle: 'Direct line to Maxler engineering team',
                onTap: () => onActionTap('mailto:support@maxler.app?subject=Maxler%20Player%20Feedback'),
              ),
              _buildDivider(),
              _buildTile(
                context: context,
                isRtl: isRtl,
                icon: Icons.shield_outlined,
                title: 'Privacy & Offline Policy',
                subtitle: 'Learn more about local vault isolation',
                onTap: () => onActionTap('https://maxler.app/privacy'),
              ),
              _buildDivider(),
              _buildTile(
                context: context,
                isRtl: isRtl,
                icon: Icons.language_rounded,
                title: 'Official Website & Docs',
                subtitle: 'https://maxler.app',
                onTap: () => onActionTap('https://maxler.app'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTile({
    required BuildContext context,
    required bool isRtl,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        child: Row(
          children: [
            Container(
              width: 44.r,
              height: 44.r,
              decoration: BoxDecoration(
                color: appColors.surfaceContainer,
                borderRadius: BorderRadius.circular(14.r),
                border: Border.all(
                  color: appColors.primaryGold.withValues(alpha: 0.3),
                  width: 1.2,
                ),
              ),
              child: Icon(
                icon,
                color: appColors.primaryGold,
                size: 22.sp,
              ),
            ),
            horizontalSpacing(16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: MaxlerTypography.bodyMedium15(appColors.textPrimary).copyWith(
                      fontWeight: AppFontWeight.bold,
                    ),
                  ),
                  verticalSpacing(3),
                  Text(
                    subtitle,
                    style: MaxlerTypography.bodyRegular12(appColors.textSecondary).copyWith(
                      fontSize: 12.5.sp,
                      fontWeight: AppFontWeight.medium,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              isRtl ? Icons.arrow_back_ios_rounded : Icons.arrow_forward_ios_rounded,
              color: appColors.textSecondary.withValues(alpha: 0.6),
              size: 15.sp,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      thickness: 1,
      color: appColors.outline.withValues(alpha: 0.1),
      indent: 20.w,
      endIndent: 20.w,
    );
  }
}
