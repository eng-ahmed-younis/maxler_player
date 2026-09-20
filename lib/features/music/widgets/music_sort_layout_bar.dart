import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_order.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_type.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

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
          GestureDetector(
            onTap: onSortTap,
            child: Row(
              children: [
                Icon(
                  Icons.sort_rounded,
                  color: appColors.primaryGold,
                  size: 18.sp,
                ),
                SizedBox(width: 8.w),
                Text(
                  sortType.getLocalizedName(context.l10n),
                  style: TextStyle(
                    color: appColors.textPrimary,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(width: 4.w),
                Icon(
                  sortOrder == AudioSortOrder.ascending
                      ? Icons.arrow_upward_rounded
                      : Icons.arrow_downward_rounded,
                  color: appColors.textSecondary,
                  size: 14.sp,
                ),
              ],
            ),
          ),
          Row(
            children: [
              GestureDetector(
                onTap: onToggleGrid,
                child: Icon(
                  Icons.grid_view_rounded,
                  color: isGridView
                      ? appColors.textPrimary
                      : appColors.textSecondary,
                  size: 20.sp,
                ),
              ),
              SizedBox(width: 16.w),
              GestureDetector(
                onTap: onToggleList,
                child: Icon(
                  Icons.checklist_rtl_rounded,
                  color: !isGridView
                      ? appColors.textPrimary
                      : appColors.textSecondary,
                  size: 22.sp,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
