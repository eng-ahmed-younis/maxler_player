import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class PlaylistsHeaderActions extends StatelessWidget {
  final String currentSortType;
  final bool isGridView;
  final VoidCallback? onSortTap;
  final VoidCallback? onViewToggleTap;
  final VoidCallback? onNewPlaylistTap;

  const PlaylistsHeaderActions({
    super.key,
    required this.currentSortType,
    required this.isGridView,
    this.onSortTap,
    this.onViewToggleTap,
    this.onNewPlaylistTap,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Row(
      children: [
        // Sort Pill Button: Date Modified
        GestureDetector(
          onTap: onSortTap,
          child: Container(
            height: 38.h,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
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
                Icon(
                  Icons.swap_vert_rounded,
                  color: appColors.primaryGold,
                  size: 18.sp,
                ),
                SizedBox(width: 6.w),
                Text(
                  currentSortType.isNotEmpty
                      ? currentSortType
                      : context.l10n.dateModified,
                  style: TextStyle(
                    color: appColors.textPrimary,
                    fontSize: 12.sp,
                    fontWeight: AppFontWeight.semiBold,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(width: 8.w),

        // View Mode Toggle Button (Grid / List)
        GestureDetector(
          onTap: onViewToggleTap,
          child: Container(
            width: 38.r,
            height: 38.r,
            decoration: BoxDecoration(
              color: appColors.surfaceContainerLow,
              shape: BoxShape.circle,
              border: Border.all(
                color: appColors.outline.withValues(alpha: 0.15),
                width: 1,
              ),
            ),
            child: Icon(
              isGridView ? Icons.view_list_rounded : Icons.grid_view_rounded,
              color: appColors.textPrimary,
              size: 20.sp,
            ),
          ),
        ),

        const Spacer(),

        // Primary Action: + New Playlist Button
        Container(
          height: 38.h,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            color: appColors.primaryGold,
            borderRadius: BorderRadius.circular(20.r),
            boxShadow: [
              BoxShadow(
                color: appColors.primaryGold.withValues(alpha: 0.3),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(20.r),
            child: InkWell(
              onTap: onNewPlaylistTap,
              borderRadius: BorderRadius.circular(20.r),
              child: Row(
                children: [
                  Icon(
                    Icons.add_rounded,
                    color: Colors.black,
                    size: 20.sp,
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    context.l10n.newPlaylist,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 13.sp,
                      fontWeight: AppFontWeight.extraBold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
