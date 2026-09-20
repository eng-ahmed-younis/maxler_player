import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class MainBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int>? onDestinationSelected;

  const MainBottomNavBar({
    super.key,
    this.selectedIndex = 0,
    this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    final navItems = [
      _NavItem(label: context.l10n.navHome, icon: Icons.home_filled),
      _NavItem(label: context.l10n.navMusic, icon: Icons.graphic_eq_rounded),
      _NavItem(label: context.l10n.navVideos, icon: Icons.slideshow_rounded),
      _NavItem(
        label: context.l10n.navPlaylists,
        icon: Icons.queue_music_rounded,
      ),
      _NavItem(label: context.l10n.navSettings, icon: Icons.tune_rounded),
    ];

    return Container(
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
      decoration: BoxDecoration(
        color: const Color(0xFF12110F),
        border: Border(
          top: BorderSide(
            color: appColors.outline.withValues(alpha: 0.12),
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(navItems.length, (index) {
            final isSelected = index == selectedIndex;
            final item = navItems[index];

            return GestureDetector(
              onTap: () => onDestinationSelected?.call(index),
              behavior: HitTestBehavior.opaque,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? appColors.primaryGold.withValues(alpha: 0.18)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Icon(
                      item.icon,
                      color: isSelected
                          ? appColors.primaryGold
                          : appColors.textSecondary,
                      size: 22.sp,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    item.label,
                    style: TextStyle(
                      color: isSelected
                          ? appColors.primaryGold
                          : appColors.textSecondary,
                      fontSize: 13.sp,
                      fontWeight:
                          isSelected ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _NavItem {
  final String label;
  final IconData icon;

  const _NavItem({required this.label, required this.icon});
}
