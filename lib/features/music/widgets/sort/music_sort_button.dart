import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_order.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_type.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

/// Standalone button widget displaying current sort type & order.
class MusicSortButton extends StatelessWidget {
  final AudioSortType sortType;
  final AudioSortOrder sortOrder;
  final VoidCallback onTap;

  const MusicSortButton({
    super.key,
    required this.sortType,
    required this.sortOrder,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20.r),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: appColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(
              color: appColors.primaryGold.withValues(alpha: 0.35),
              width: 1.2,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.sort_rounded,
                color: appColors.primaryGold,
                size: 22.sp,
              ),
              SizedBox(width: 8.w),
              Text(
                sortType.getLocalizedName(context.currentLocalizations),
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(width: 6.w),
              Icon(
                sortOrder == AudioSortOrder.ascending
                    ? Icons.arrow_upward_rounded
                    : Icons.arrow_downward_rounded,
                color: appColors.primaryGold,
                size: 18.sp,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
