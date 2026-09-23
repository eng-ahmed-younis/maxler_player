import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class PlaylistsBackupCard extends StatelessWidget {
  final VoidCallback? onBackupTap;

  const PlaylistsBackupCard({
    super.key,
    this.onBackupTap,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: appColors.outline.withValues(alpha: 0.12),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 44.r,
            height: 44.r,
            decoration: BoxDecoration(
              color: appColors.surfaceContainer,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: appColors.primaryGold.withValues(alpha: 0.25),
                width: 1,
              ),
            ),
            child: Center(
              child: Icon(
                Icons.sd_card_rounded,
                color: appColors.primaryGold,
                size: 22.sp,
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.localMetadataBackup,
                  style: TextStyle(
                    color: appColors.textPrimary,
                    fontSize: 13.sp,
                    fontWeight: AppFontWeight.bold,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  context.l10n.localMetadataBackupDesc,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: appColors.textSecondary,
                    fontSize: 11.sp,
                    fontWeight: AppFontWeight.regular,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          GestureDetector(
            onTap: onBackupTap,
            child: Container(
              width: 36.r,
              height: 36.r,
              decoration: BoxDecoration(
                color: appColors.primaryGold.withValues(alpha: 0.15),
                shape: BoxShape.circle,
                border: Border.all(
                  color: appColors.primaryGold.withValues(alpha: 0.4),
                  width: 1,
                ),
              ),
              child: Icon(
                Icons.download_rounded,
                color: appColors.primaryGold,
                size: 20.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
