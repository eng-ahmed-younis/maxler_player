import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/ui_models/music_view_mode.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

/// Standalone widget handling smooth, fast Grid vs List view mode toggling.
class MusicViewModeButton extends StatelessWidget {
  final bool isGridView;
  final ValueChanged<MusicViewMode> onViewModeChanged;

  const MusicViewModeButton({
    super.key,
    required this.isGridView,
    required this.onViewModeChanged,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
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
          // Grid View Option Button
          _ModeItemButton(
            icon: Icons.grid_view_rounded,
            iconSize: 20.sp,
            isSelected: isGridView,
            appColors: appColors,
            onTap: isGridView ? null : () => onViewModeChanged(MusicViewMode.grid),
          ),
          SizedBox(width: 4.w),

          // List View Option Button
          _ModeItemButton(
            icon: Icons.checklist_rtl_rounded,
            iconSize: 22.sp,
            isSelected: !isGridView,
            appColors: appColors,
            onTap: !isGridView ? null : () => onViewModeChanged(MusicViewMode.list),
          ),
        ],
      ),
    );
  }
}

class _ModeItemButton extends StatelessWidget {
  final IconData icon;
  final double iconSize;
  final bool isSelected;
  final AppThemeColors appColors;
  final VoidCallback? onTap;

  const _ModeItemButton({
    required this.icon,
    required this.iconSize,
    required this.isSelected,
    required this.appColors,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeOutCubic,
      height: 38.h,
      width: isSelected ? 52.w : 40.w,
      decoration: BoxDecoration(
        color: isSelected
            ? appColors.primaryGold.withValues(alpha: 0.22)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isSelected
              ? appColors.primaryGold.withValues(alpha: 0.4)
              : Colors.transparent,
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16.r),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16.r),
          splashColor: appColors.primaryGold.withValues(alpha: 0.15),
          highlightColor: appColors.primaryGold.withValues(alpha: 0.08),
          child: Center(
            child: Icon(
              icon,
              size: iconSize,
              color: isSelected
                  ? appColors.primaryGold
                  : appColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
