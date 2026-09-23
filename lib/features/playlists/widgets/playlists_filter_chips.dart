import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class PlaylistsFilterChips extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int>? onFilterSelected;

  const PlaylistsFilterChips({
    super.key,
    required this.selectedIndex,
    this.onFilterSelected,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    final categories = [
      context.l10n.allCollections,
      context.l10n.pureAudio,
      context.l10n.cinemaAndVideo,
    ];

    return SizedBox(
      height: 36.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (context, index) => SizedBox(width: 8.w),
        itemBuilder: (context, index) {
          final isSelected = index == selectedIndex;
          return GestureDetector(
            onTap: () => onFilterSelected?.call(index),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: isSelected
                    ? appColors.primaryGold.withValues(alpha: 0.18)
                    : appColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(
                  color: isSelected
                      ? appColors.primaryGold
                      : appColors.outline.withValues(alpha: 0.15),
                  width: 1,
                ),
              ),
              child: Center(
                child: Text(
                  categories[index],
                  style: TextStyle(
                    color: isSelected
                        ? appColors.primaryGold
                        : appColors.textSecondary,
                    fontSize: 12.sp,
                    fontWeight: isSelected ? AppFontWeight.bold : AppFontWeight.medium,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
