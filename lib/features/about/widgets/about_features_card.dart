import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/helpers/helpers.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/theme/maxler_typography.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class AboutFeaturesCard extends StatelessWidget {
  final AppThemeColors appColors;

  const AboutFeaturesCard({super.key, required this.appColors});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: EdgeInsets.all(28.w),
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(28.r),
        border: Border.all(
          color: appColors.primaryGold.withValues(alpha: 0.25),
          width: 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                  color: appColors.primaryGold.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(Icons.auto_awesome_rounded, color: appColors.primaryGold, size: 22.sp),
              ),
              horizontalSpacing(14),
              Expanded(
                child: Text(
                  l10n.acousticCraftsmanshipTitle,
                  style: MaxlerTypography.titleSemiBold18(appColors.textPrimary).copyWith(
                    fontSize: 17.sp,
                    fontWeight: AppFontWeight.extraBold,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ],
          ),
          verticalSpacing(20),
          _buildFeatureItem(
            icon: Icons.headphones_rounded,
            title: l10n.losslessAudioEngineTitle,
            subtitle: l10n.losslessAudioEngineSub,
          ),
          verticalSpacing(16),
          _buildFeatureItem(
            icon: Icons.movie_filter_rounded,
            title: l10n.cinemaVaultTitle,
            subtitle: l10n.cinemaVaultSub,
          ),
          verticalSpacing(16),
          _buildFeatureItem(
            icon: Icons.shield_rounded,
            title: l10n.offlinePrivacyTitle,
            subtitle: l10n.offlinePrivacySub,
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureItem({required IconData icon, required String title, required String subtitle}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(10.r),
          decoration: BoxDecoration(
            color: appColors.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: appColors.outline.withValues(alpha: 0.15)),
          ),
          child: Icon(icon, color: appColors.primaryGold, size: 20.sp),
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
              verticalSpacing(4),
              Text(
                subtitle,
                style: MaxlerTypography.bodyRegular14(appColors.textSecondary).copyWith(
                  fontSize: 13.5.sp,
                  height: 1.4,
                  fontWeight: AppFontWeight.medium,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
