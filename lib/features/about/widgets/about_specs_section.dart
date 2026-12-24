import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';

class AboutSpecsSection extends StatelessWidget {
  final AppThemeColors appColors;

  const AboutSpecsSection({
    super.key,
    required this.appColors,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.currentLocalizations;
    final specs = [
      _SpecItem(
        icon: Icons.stream_rounded,
        title: l10n.onlineMusicTitle,
        subtitle: l10n.onlineMusicSubtitle,
      ),
      _SpecItem(
        icon: Icons.audio_file_rounded,
        title: l10n.losslessCodecTitle,
        subtitle: l10n.losslessCodecSub,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Text(
            l10n.engineAndArchitectureHeading,
            style: TextStyle(
              color: appColors.primaryGold,
              fontSize: 14.sp,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.4,
            ),
          ),
        ),
        SizedBox(height: 14.h),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: specs.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14.w,
            mainAxisSpacing: 14.h,
            childAspectRatio: 1.08,
          ),
          itemBuilder: (context, index) {
            final spec = specs[index];
            return Container(
              padding: EdgeInsets.all(18.r),
              decoration: BoxDecoration(
                color: appColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(22.r),
                border: Border.all(
                  color: appColors.outline.withValues(alpha: 0.15),
                  width: 1.2,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40.r,
                    height: 40.r,
                    decoration: BoxDecoration(
                      color: appColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: appColors.primaryGold.withValues(alpha: 0.35),
                        width: 1.2,
                      ),
                    ),
                    child: Icon(
                      spec.icon,
                      color: appColors.primaryGold,
                      size: 22.sp,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    spec.title,
                    style: TextStyle(
                      color: appColors.textPrimary,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w700,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    spec.subtitle,
                    style: TextStyle(
                      color: appColors.textSecondary,
                      fontSize: 12.sp,
                      height: 1.35,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

class _SpecItem {
  final IconData icon;
  final String title;
  final String subtitle;

  const _SpecItem({
    required this.icon,
    required this.title,
    required this.subtitle,
  });
}
