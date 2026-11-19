import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class HomeFirstRunWelcomeSection extends StatelessWidget {
  final VoidCallback? onScanStoragePressed;
  final VoidCallback? onSelectFoldersPressed;

  const HomeFirstRunWelcomeSection({
    super.key,
    this.onScanStoragePressed,
    this.onSelectFoldersPressed,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildOfflineSanctuaryBadge(appColors, context),
          SizedBox(height: 10.h),
          Text(
            context.currentLocalizations.welcomeToMaxler,
            style: TextStyle(
              color: appColors.textPrimary,
              fontSize: 32.sp,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.6,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            context.currentLocalizations.welcomeSubtitle,
            style: TextStyle(
              color: appColors.textSecondary,
              fontSize: 13.sp,
              height: 1.45,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 20.h),
          _buildPrimaryGoldButton(
            appColors: appColors,
            icon: Icons.sync_rounded,
            label: context.currentLocalizations.scanDeviceStorage,
            onTap: onScanStoragePressed,
          ),
          SizedBox(height: 12.h),
          _buildSecondaryDarkButton(
            appColors: appColors,
            icon: Icons.folder_open_rounded,
            label: context.currentLocalizations.selectSpecificFolders,
            onTap: onSelectFoldersPressed,
          ),
          SizedBox(height: 12.h),
          Center(
            child: Text(
              context.currentLocalizations.scanStorageNote,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: appColors.textSecondary.withValues(alpha: 0.7),
                fontSize: 11.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOfflineSanctuaryBadge(
    AppThemeColors appColors,
    BuildContext context,
  ) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8.r,
          height: 8.r,
          decoration: BoxDecoration(
            color: appColors.primaryGold,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: appColors.primaryGold.withValues(alpha: 0.6),
                blurRadius: 6,
                spreadRadius: 1,
              ),
            ],
          ),
        ),
        SizedBox(width: 8.w),
        Text(
          context.currentLocalizations.offlineSanctuary,
          style: TextStyle(
            color: appColors.primaryGold,
            fontSize: 12.sp,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }

  Widget _buildPrimaryGoldButton({
    required AppThemeColors appColors,
    required IconData icon,
    required String label,
    VoidCallback? onTap,
  }) {
    return Container(
      width: double.infinity,
      height: 52.h,
      decoration: BoxDecoration(
        color: appColors.primaryGold,
        borderRadius: BorderRadius.circular(26.r),
        boxShadow: [
          BoxShadow(
            color: appColors.primaryGold.withValues(alpha: 0.25),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(26.r),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(26.r),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: Colors.black,
                size: 22.sp,
              ),
              SizedBox(width: 10.w),
              Text(
                label,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSecondaryDarkButton({
    required AppThemeColors appColors,
    required IconData icon,
    required String label,
    VoidCallback? onTap,
  }) {
    return Container(
      width: double.infinity,
      height: 52.h,
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(26.r),
        border: Border.all(
          color: appColors.outline.withValues(alpha: 0.18),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(26.r),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(26.r),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: appColors.primaryGold,
                size: 20.sp,
              ),
              SizedBox(width: 10.w),
              Text(
                label,
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
