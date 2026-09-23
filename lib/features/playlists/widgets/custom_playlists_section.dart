import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/playlists/playlist_detail_screen.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_state.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class CustomPlaylistsSection extends StatelessWidget {
  final List<CustomPlaylistItemData> playlists;
  final VoidCallback? onBatchEditTap;
  final ValueChanged<CustomPlaylistItemData>? onPlaylistPlayTap;
  final ValueChanged<CustomPlaylistItemData>? onPlaylistOptionsTap;

  const CustomPlaylistsSection({
    super.key,
    required this.playlists,
    this.onBatchEditTap,
    this.onPlaylistPlayTap,
    this.onPlaylistOptionsTap,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header Row (CUSTOM PLAYLISTS (8) | Batch Edit >)
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              context.l10n.customPlaylistsHeader(playlists.length.toString()),
              style: TextStyle(
                color: appColors.textSecondary,
                fontSize: 11.sp,
                fontWeight: AppFontWeight.extraBold,
                letterSpacing: 1.1,
              ),
            ),
            GestureDetector(
              onTap: onBatchEditTap,
              child: Text(
                context.l10n.batchEdit,
                style: TextStyle(
                  color: appColors.primaryGold,
                  fontSize: 12.sp,
                  fontWeight: AppFontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),

        // Custom Playlists List
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: playlists.length,
          separatorBuilder: (context, index) => SizedBox(height: 10.h),
          itemBuilder: (context, index) {
            final playlist = playlists[index];
            return _buildCustomPlaylistCard(context, appColors, playlist);
          },
        ),
      ],
    );
  }

  Widget _buildCustomPlaylistCard(
    BuildContext context,
    AppThemeColors appColors,
    CustomPlaylistItemData playlist,
  ) {
    return InkWell(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => PlaylistDetailScreen(playlist: playlist),
          ),
        );
      },
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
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
            // Playlist Artwork Thumbnail Box with Format Tag
            SizedBox(
              width: 58.r,
              height: 58.r,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: playlist.thumbnailGradient,
                      ),
                      border: Border.all(
                        color: appColors.primaryGold.withValues(alpha: 0.25),
                        width: 1,
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        playlist.thumbnailIcon,
                        color: appColors.primaryGold.withValues(alpha: 0.8),
                        size: 26.sp,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 4.h,
                    left: 4.w,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 5.w,
                        vertical: 1.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.85),
                        borderRadius: BorderRadius.circular(4.r),
                        border: Border.all(
                          color: appColors.primaryGold.withValues(alpha: 0.4),
                          width: 0.5,
                        ),
                      ),
                      child: Text(
                        playlist.formatTag,
                        style: TextStyle(
                          color: appColors.primaryGold,
                          fontSize: 8.sp,
                          fontWeight: AppFontWeight.extraBold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 12.w),

            // Title, Tracks/Duration Info & Tag Badge
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    playlist.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: appColors.textPrimary,
                      fontSize: 14.sp,
                      fontWeight: AppFontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    playlist.tracksInfo,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: appColors.textSecondary,
                      fontSize: 11.sp,
                      fontWeight: AppFontWeight.regular,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      Icon(
                        playlist.badgeIcon,
                        color: appColors.primaryGold,
                        size: 13.sp,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        playlist.badgeText,
                        style: TextStyle(
                          color: appColors.primaryGold,
                          fontSize: 10.sp,
                          fontWeight: AppFontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(width: 8.w),

            // Play Circle Action Button
            GestureDetector(
              onTap: () => onPlaylistPlayTap?.call(playlist),
              child: Container(
                width: 36.r,
                height: 36.r,
                decoration: BoxDecoration(
                  color: appColors.surfaceContainer,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: appColors.primaryGold.withValues(alpha: 0.4),
                    width: 1,
                  ),
                ),
                child: Icon(
                  Icons.play_arrow_rounded,
                  color: appColors.primaryGold,
                  size: 22.sp,
                ),
              ),
            ),
            SizedBox(width: 6.w),

            // More Options Button
            GestureDetector(
              onTap: () => onPlaylistOptionsTap?.call(playlist),
              child: Icon(
                Icons.more_vert_rounded,
                color: appColors.textSecondary,
                size: 20.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
