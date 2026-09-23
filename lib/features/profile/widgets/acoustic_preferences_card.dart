import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class AcousticPreferencesCard extends StatelessWidget {
  const AcousticPreferencesCard({super.key});

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.l10n;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: appColors.outline.withValues(alpha: 0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.graphic_eq_rounded, color: appColors.primaryGold, size: 20.sp),
              SizedBox(width: 8.w),
              Text(
                l10n.acousticPreferences,
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 16.sp,
                  fontWeight: AppFontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(12.r),
                  decoration: BoxDecoration(
                    color: appColors.surfaceContainerLow.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.dspEngine,
                        style: TextStyle(
                          color: appColors.textSecondary,
                          fontSize: 10.sp,
                          fontWeight: AppFontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        l10n.bitExactPass,
                        style: TextStyle(
                          color: appColors.textPrimary,
                          fontSize: 14.sp,
                          fontWeight: AppFontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        l10n.hardwareEqOff,
                        style: TextStyle(
                          color: appColors.textSecondary,
                          fontSize: 11.sp,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Row(
                        children: List.generate(
                          6,
                          (index) => Container(
                            width: 8.r,
                            height: 8.r,
                            margin: EdgeInsets.only(right: 4.w),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: index < 5 ? appColors.primaryGold : appColors.outline.withValues(alpha: 0.3),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(12.r),
                  decoration: BoxDecoration(
                    color: appColors.surfaceContainerLow.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.coreDecoder,
                        style: TextStyle(
                          color: appColors.textSecondary,
                          fontSize: 10.sp,
                          fontWeight: AppFontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        l10n.ffmpegCore,
                        style: TextStyle(
                          color: appColors.textPrimary,
                          fontSize: 14.sp,
                          fontWeight: AppFontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        l10n.ffmpegFormats,
                        style: TextStyle(
                          color: appColors.textSecondary,
                          fontSize: 11.sp,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        l10n.hwAccActive,
                        style: TextStyle(
                          color: appColors.primaryGold,
                          fontSize: 11.sp,
                          fontWeight: AppFontWeight.semiBold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
