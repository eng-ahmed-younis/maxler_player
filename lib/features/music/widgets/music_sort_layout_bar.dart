import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_order.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_type.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class MusicSortLayoutBar extends StatelessWidget {
  final AudioSortType sortType;
  final AudioSortOrder sortOrder;
  final bool isGridView;
  final VoidCallback onSortTap;
  final VoidCallback onToggleGrid;
  final VoidCallback onToggleList;

  const MusicSortLayoutBar({
    super.key,
    required this.sortType,
    required this.sortOrder,
    required this.isGridView,
    required this.onSortTap,
    required this.onToggleGrid,
    required this.onToggleList,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Sort Type Button Pill ("Date Added", "Title", etc.)
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onSortTap,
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
                      sortType.getLocalizedName(context.l10n),
                      style: TextStyle(
                        color: appColors.textPrimary,
                        fontSize: 15.sp,
                        fontWeight: AppFontWeight.bold,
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
          ),

          // Layout Mode Controls (Grid / List)
          Container(
            padding: EdgeInsets.all(4.r),
            decoration: BoxDecoration(
              color: appColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(
                color: appColors.outline.withValues(alpha: 0.15),
                width: 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: onToggleGrid,
                  child: Container(
                    padding: EdgeInsets.all(6.r),
                    decoration: BoxDecoration(
                      color: isGridView
                          ? appColors.primaryGold.withValues(alpha: 0.2)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Icon(
                      Icons.grid_view_rounded,
                      color: isGridView
                          ? appColors.primaryGold
                          : appColors.textSecondary,
                      size: 22.sp,
                    ),
                  ),
                ),
                SizedBox(width: 4.w),
                GestureDetector(
                  onTap: onToggleList,
                  child: Container(
                    padding: EdgeInsets.all(6.r),
                    decoration: BoxDecoration(
                      color: !isGridView
                          ? appColors.primaryGold.withValues(alpha: 0.2)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Icon(
                      Icons.checklist_rtl_rounded,
                      color: !isGridView
                          ? appColors.primaryGold
                          : appColors.textSecondary,
                      size: 24.sp,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
