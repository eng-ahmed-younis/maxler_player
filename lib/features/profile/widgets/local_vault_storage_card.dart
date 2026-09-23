import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class LocalVaultStorageCard extends StatelessWidget {
  final double usedSpaceGb;
  final double totalSpaceGb;
  final double musicGb;
  final double videoGb;
  final int tracksCount;
  final int videosCount;
  final int playlistsCount;

  const LocalVaultStorageCard({
    super.key,
    required this.usedSpaceGb,
    required this.totalSpaceGb,
    required this.musicGb,
    required this.videoGb,
    required this.tracksCount,
    required this.videosCount,
    required this.playlistsCount,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.l10n;
    final percent = totalSpaceGb > 0 ? (usedSpaceGb / totalSpaceGb) * 100 : 0.0;
    final freeGb = totalSpaceGb - usedSpaceGb > 0 ? totalSpaceGb - usedSpaceGb : 0.0;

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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.sd_storage_rounded, color: appColors.primaryGold, size: 20.sp),
                  SizedBox(width: 8.w),
                  Text(
                    l10n.localVaultStorage,
                    style: TextStyle(
                      color: appColors.textPrimary,
                      fontSize: 16.sp,
                      fontWeight: AppFontWeight.bold,
                    ),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: appColors.primaryGold.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: Text(
                  l10n.indexed,
                  style: TextStyle(
                    color: appColors.primaryGold,
                    fontSize: 10.sp,
                    fontWeight: AppFontWeight.extraBold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${usedSpaceGb.toStringAsFixed(1)} GB',
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 24.sp,
                  fontWeight: AppFontWeight.extraBold,
                ),
              ),
              Text(
                l10n.percentFull(percent.toStringAsFixed(1)),
                style: TextStyle(
                  color: appColors.primaryGold,
                  fontSize: 13.sp,
                  fontWeight: AppFontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 4.h),
          Text(
            l10n.internalStorageSub,
            style: TextStyle(
              color: appColors.textSecondary,
              fontSize: 12.sp,
            ),
          ),
          SizedBox(height: 12.h),
          ClipRRect(
            borderRadius: BorderRadius.circular(6.r),
            child: LinearProgressIndicator(
              value: totalSpaceGb > 0 ? (usedSpaceGb / totalSpaceGb).clamp(0.0, 1.0) : 0.0,
              minHeight: 8.h,
              backgroundColor: appColors.surfaceContainerLow,
              color: appColors.primaryGold,
            ),
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              _buildLegendDot(
                color: appColors.primaryGold,
                label: 'Lossless Music\n${musicGb.toStringAsFixed(1)} GB',
              ),
              SizedBox(width: 16.w),
              _buildLegendDot(
                color: Colors.amber.shade700,
                label: 'Cinema & Video\n${videoGb.toStringAsFixed(1)} GB',
              ),
              SizedBox(width: 16.w),
              _buildLegendDot(
                color: appColors.textSecondary.withValues(alpha: 0.4),
                label: 'Free Space\n${freeGb.toStringAsFixed(1)} GB',
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Divider(color: appColors.outline.withValues(alpha: 0.15), height: 1),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem(appColors, tracksCount.toString(), l10n.profileTracks, l10n.profileTracksSubtitle),
              _buildStatDivider(appColors),
              _buildStatItem(appColors, videosCount.toString(), l10n.profileVideos, l10n.profileVideosSubtitle),
              _buildStatDivider(appColors),
              _buildStatItem(appColors, playlistsCount.toString(), l10n.profilePlaylists, l10n.profilePlaylistsSubtitle),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLegendDot({required Color color, required String label}) {
    return Row(
      children: [
        Container(
          width: 8.r,
          height: 8.r,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        SizedBox(width: 6.w),
        Text(
          label,
          style: TextStyle(
            color: Colors.white70,
            fontSize: 11.sp,
            height: 1.2,
          ),
        ),
      ],
    );
  }

  Widget _buildStatItem(AppThemeColors appColors, String value, String title, String subtitle) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: appColors.textPrimary,
            fontSize: 18.sp,
            fontWeight: AppFontWeight.extraBold,
          ),
        ),
        SizedBox(height: 2.h),
        Text(
          title,
          style: TextStyle(
            color: appColors.textSecondary,
            fontSize: 12.sp,
            fontWeight: AppFontWeight.semiBold,
          ),
        ),
        SizedBox(height: 2.h),
        Text(
          subtitle,
          style: TextStyle(
            color: appColors.textSecondary.withValues(alpha: 0.6),
            fontSize: 10.sp,
          ),
        ),
      ],
    );
  }

  Widget _buildStatDivider(AppThemeColors appColors) {
    return Container(
      width: 1.w,
      height: 36.h,
      color: appColors.outline.withValues(alpha: 0.15),
    );
  }
}
