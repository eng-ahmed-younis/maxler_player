import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/helpers/helpers.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/theme/maxler_typography.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class AboutSocialLinks extends StatelessWidget {
  final AppThemeColors appColors;
  final ValueChanged<String> onSocialTap;

  const AboutSocialLinks({
    super.key,
    required this.appColors,
    required this.onSocialTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          context.l10n.followUs.toUpperCase(),
          style: MaxlerTypography.bodyRegular12(appColors.textSecondary).copyWith(
            fontWeight: AppFontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        verticalSpacing(16),
        Wrap(
          spacing: 10.w,
          runSpacing: 10.h,
          alignment: WrapAlignment.center,
          children: [
            _buildSocialItem(
              appColors: appColors,
              icon: Icons.language_rounded,
              label: 'Web',
              color: appColors.primaryGold,
              onTap: () => onSocialTap('https://maxler.app'),
            ),
            _buildSocialItem(
              appColors: appColors,
              icon: Icons.facebook_rounded,
              label: 'Facebook',
              color: const Color(0xFF1877F2),
              onTap: () => onSocialTap('https://facebook.com/maxlerapp'),
            ),
            _buildSocialItem(
              appColors: appColors,
              icon: Icons.camera_alt_rounded,
              label: 'Instagram',
              color: const Color(0xFFE4405F),
              onTap: () => onSocialTap('https://instagram.com/maxlerapp'),
            ),
            _buildSocialItem(
              appColors: appColors,
              icon: Icons.alternate_email_rounded,
              label: 'X / Twitter',
              color: const Color(0xFF1DA1F2),
              onTap: () => onSocialTap('https://twitter.com/maxlerapp'),
            ),
          ],
        ),
        verticalSpacing(24),
        Text(
          'Crafted with precision for audiophiles worldwide.\n© ${DateTime.now().year} Maxler Acoustic Audio.',
          textAlign: TextAlign.center,
          style: MaxlerTypography.labelMedium11(appColors.textSecondary.withValues(alpha: 0.6)).copyWith(
            fontSize: 11.sp,
            height: 1.4,
          ),
        ),
      ],
    );
  }

  Widget _buildSocialItem({
    required AppThemeColors appColors,
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.r),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: appColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: appColors.outline.withValues(alpha: 0.12),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: color,
                size: 20.sp,
              ),
              horizontalSpacing(6),
              Text(
                label,
                style: MaxlerTypography.labelSemiBold13(appColors.textPrimary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
