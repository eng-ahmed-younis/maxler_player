import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class NowPlayingUpNextHint extends StatelessWidget {
  final int queueCount;
  final VoidCallback? onTap;

  const NowPlayingUpNextHint({
    super.key,
    this.queueCount = 14,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Top Drag Handle Bar
            Container(
              width: 36.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: appColors.outline.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            SizedBox(height: 8.h),

            // Chevron + Text Row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.keyboard_arrow_up_rounded,
                  color: appColors.primaryGold,
                  size: 18.sp,
                ),
                SizedBox(width: 4.w),
                Text(
                  context.l10n.swipeUpForNext(queueCount.toString()),
                  style: TextStyle(
                    color: appColors.textSecondary,
                    fontSize: 12.sp,
                    fontWeight: AppFontWeight.semiBold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
