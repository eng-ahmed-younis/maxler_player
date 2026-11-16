import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class HomeAcousticTestCard extends StatelessWidget {
  final VoidCallback? onRunTestPressed;

  const HomeAcousticTestCard({
    super.key,
    this.onRunTestPressed,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Container(
        padding: EdgeInsets.all(20.r),
        decoration: BoxDecoration(
          color: appColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(
            color: appColors.outline.withValues(alpha: 0.12),
            width: 1,
          ),
        ),
        child: Column(
          children: [
            Container(
              width: 48.r,
              height: 48.r,
              decoration: BoxDecoration(
                color: appColors.surfaceContainer,
                shape: BoxShape.circle,
                border: Border.all(
                  color: appColors.primaryGold.withValues(alpha: 0.3),
                  width: 1,
                ),
              ),
              child: Center(
                child: Icon(
                  Icons.graphic_eq_rounded,
                  color: appColors.primaryGold,
                  size: 24.sp,
                ),
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              context.currentLocalizations.noTracksStoredYet,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: appColors.textPrimary,
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.3,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              context.currentLocalizations.acousticTestDesc,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: appColors.textSecondary,
                fontSize: 12.sp,
                height: 1.4,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: 18.h),
            Container(
              height: 44.h,
              decoration: BoxDecoration(
                color: appColors.surfaceContainer,
                borderRadius: BorderRadius.circular(22.r),
                border: Border.all(
                  color: appColors.primaryGold.withValues(alpha: 0.5),
                  width: 1,
                ),
              ),
              child: Material(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(22.r),
                child: InkWell(
                  onTap: onRunTestPressed,
                  borderRadius: BorderRadius.circular(22.r),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Center(
                      child: Text(
                        context.currentLocalizations.runNoiseTest,
                        style: TextStyle(
                          color: appColors.primaryGold,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
