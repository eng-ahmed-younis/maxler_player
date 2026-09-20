import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class MainTopBar extends StatelessWidget {
  final String? title;
  final VoidCallback? onSearchPressed;
  final VoidCallback? onFilterPressed;
  final VoidCallback? onProfilePressed;

  const MainTopBar({
    super.key,
    this.title,
    this.onSearchPressed,
    this.onFilterPressed,
    this.onProfilePressed,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final displayTitle = title ?? context.l10n.homeTitle;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Left: Equalizer App Emblem Badge
          _buildAppLogoEmblem(appColors),
          SizedBox(width: 12.w),

          // Center: Subtitle + Dynamic Tab Title
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  context.l10n.maxlerBrandSubtitle,
                  style: TextStyle(
                    color: appColors.primaryGold,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.2,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  displayTitle,
                  style: TextStyle(
                    color: appColors.textPrimary,
                    fontSize: 26.sp,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
          ),

          // Right: Action Buttons (Search, Filter, Profile)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildActionButton(
                appColors: appColors,
                icon: Icons.search_rounded,
                onTap: onSearchPressed,
              ),
              SizedBox(width: 10.w),
              _buildActionButton(
                appColors: appColors,
                icon: Icons.tune_rounded,
                onTap: onFilterPressed,
              ),
              SizedBox(width: 10.w),
              _buildActionButton(
                appColors: appColors,
                icon: Icons.person_outline_rounded,
                onTap: onProfilePressed,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAppLogoEmblem(AppThemeColors appColors) {
    return Container(
      width: 44.r,
      height: 44.r,
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        shape: BoxShape.circle,
        border: Border.all(
          color: appColors.primaryGold.withValues(alpha: 0.35),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: appColors.primaryGold.withValues(alpha: 0.1),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Center(
        child: Icon(
          Icons.graphic_eq_rounded,
          color: appColors.primaryGold,
          size: 22.sp,
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required AppThemeColors appColors,
    required IconData icon,
    VoidCallback? onTap,
  }) {
    return Container(
      width: 40.r,
      height: 40.r,
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        shape: BoxShape.circle,
        border: Border.all(
          color: appColors.outline.withValues(alpha: 0.15),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: Center(
            child: Icon(
              icon,
              color: appColors.textPrimary,
              size: 20.sp,
            ),
          ),
        ),
      ),
    );
  }
}
