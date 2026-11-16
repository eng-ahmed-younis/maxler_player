import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class HomeCraftsmanshipPrinciplesCard extends StatelessWidget {
  const HomeCraftsmanshipPrinciplesCard({super.key});

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    final principles = [
      context.currentLocalizations.principle1,
      context.currentLocalizations.principle2,
      context.currentLocalizations.principle3,
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: appColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(
            color: appColors.outline.withValues(alpha: 0.12),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 36.r,
                  height: 36.r,
                  decoration: BoxDecoration(
                    color: appColors.surfaceContainer,
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(
                      color: appColors.primaryGold.withValues(alpha: 0.3),
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    Icons.security_rounded,
                    color: appColors.primaryGold,
                    size: 20.sp,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.currentLocalizations.craftsmanshipPrinciplesTitle,
                        style: TextStyle(
                          color: appColors.textPrimary,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        context.currentLocalizations.craftsmanshipSubtitle,
                        style: TextStyle(
                          color: appColors.textSecondary,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: principles.length,
              separatorBuilder: (context, index) => SizedBox(height: 10.h),
              itemBuilder: (context, index) {
                final text = principles[index];
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.check_circle_outline_rounded,
                      color: appColors.primaryGold,
                      size: 16.sp,
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Text(
                        text,
                        style: TextStyle(
                          color: appColors.textPrimary.withValues(alpha: 0.9),
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          height: 1.35,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
