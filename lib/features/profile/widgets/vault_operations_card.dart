import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/rtl_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class VaultOperationsCard extends StatelessWidget {
  final VoidCallback onRescanPressed;
  final bool isRescanning;
  final List<String> mountedDirectories;

  const VaultOperationsCard({
    super.key,
    required this.onRescanPressed,
    required this.isRescanning,
    required this.mountedDirectories,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.l10n;
    final isRtl = context.isRtl;

    final dirsText = mountedDirectories.isNotEmpty
        ? '${mountedDirectories.join(", ")} (${mountedDirectories.length} paths)'
        : l10n.mountedDirsValue;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: appColors.outline.withValues(alpha: 0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.folder_special_rounded, color: appColors.primaryGold, size: 20.sp),
              SizedBox(width: 8.w),
              Text(
                l10n.vaultOperations,
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 16.sp,
                  fontWeight: AppFontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          _buildOperationTile(
            context: context,
            appColors: appColors,
            isRtl: isRtl,
            icon: Icons.folder_open_rounded,
            title: l10n.mountedVaultDirs,
            subtitle: dirsText,
            showChevron: true,
            onTap: () {},
          ),
          _buildDivider(appColors),
          _buildOperationTile(
            context: context,
            appColors: appColors,
            isRtl: isRtl,
            icon: Icons.library_music_rounded,
            title: l10n.backupExportPlaylists,
            subtitle: l10n.backupExportValue,
            trailingIcon: Icons.download_rounded,
            onTap: () {},
          ),
          _buildDivider(appColors),
          _buildOperationTile(
            context: context,
            appColors: appColors,
            isRtl: isRtl,
            icon: Icons.refresh_rounded,
            title: l10n.rescanMediaDirectory,
            subtitle: l10n.rescanMediaValue,
            actionText: isRescanning ? l10n.scanning : l10n.scanNow,
            onTap: onRescanPressed,
          ),
        ],
      ),
    );
  }

  Widget _buildDivider(AppThemeColors appColors) {
    return Divider(
      color: appColors.outline.withValues(alpha: 0.1),
      height: 24.h,
    );
  }

  Widget _buildOperationTile({
    required BuildContext context,
    required AppThemeColors appColors,
    required bool isRtl,
    required IconData icon,
    required String title,
    required String subtitle,
    bool showChevron = false,
    IconData? trailingIcon,
    String? actionText,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10.r),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 4.h),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                color: appColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(icon, color: appColors.primaryGold, size: 20.sp),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: appColors.textPrimary,
                      fontSize: 14.sp,
                      fontWeight: AppFontWeight.semiBold,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: appColors.textSecondary,
                      fontSize: 11.sp,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            if (showChevron)
              Icon(
                isRtl ? Icons.chevron_left_rounded : Icons.chevron_right_rounded,
                color: appColors.textSecondary,
                size: 20.sp,
              ),
            if (trailingIcon != null)
              Icon(trailingIcon, color: appColors.primaryGold, size: 20.sp),
            if (actionText != null)
              TextButton(
                onPressed: onTap,
                style: TextButton.styleFrom(
                  foregroundColor: appColors.primaryGold,
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                  backgroundColor: appColors.primaryGold.withValues(alpha: 0.1),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                ),
                child: Text(
                  actionText,
                  style: TextStyle(fontSize: 12.sp, fontWeight: AppFontWeight.bold),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
