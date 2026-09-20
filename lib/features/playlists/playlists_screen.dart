import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class PlaylistItemData {
  final String title;
  final String itemCount;
  final String format;
  final IconData icon;

  const PlaylistItemData({
    required this.title,
    required this.itemCount,
    required this.format,
    required this.icon,
  });
}

class PlaylistsScreen extends StatelessWidget {
  const PlaylistsScreen({super.key});

  final List<PlaylistItemData> _demoPlaylists = const [
    PlaylistItemData(
      title: 'Acoustic Warmth Master Sets',
      itemCount: '48 tracks',
      format: 'M3U8',
      icon: Icons.graphic_eq_rounded,
    ),
    PlaylistItemData(
      title: 'Hi-Res FLAC Sanctuary',
      itemCount: '128 tracks',
      format: 'M3U',
      icon: Icons.queue_music_rounded,
    ),
    PlaylistItemData(
      title: 'Late Night Cinema Queue',
      itemCount: '12 videos',
      format: 'LOCAL',
      icon: Icons.slideshow_rounded,
    ),
    PlaylistItemData(
      title: 'Spoken Word Vault',
      itemCount: '34 items',
      format: 'M4B',
      icon: Icons.mic_none_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Action Row
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  context.l10n.playlistsQueue,
                  style: TextStyle(
                    color: appColors.textPrimary,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                _buildImportM3uButton(context, appColors),
              ],
            ),
          ),
          SizedBox(height: 14.h),

          // Playlists List
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: _demoPlaylists.length,
            separatorBuilder: (context, index) => SizedBox(height: 12.h),
            itemBuilder: (context, index) {
              final playlist = _demoPlaylists[index];
              return _buildPlaylistCard(context, appColors, playlist);
            },
          ),
          SizedBox(height: 24.h),
        ],
      ),
    );
  }

  Widget _buildImportM3uButton(
    BuildContext context,
    AppThemeColors appColors,
  ) {
    return Container(
      height: 36.h,
      decoration: BoxDecoration(
        color: appColors.primaryGold.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(
          color: appColors.primaryGold.withValues(alpha: 0.4),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(18.r),
        child: InkWell(
          onTap: () {
            // Handle import M3U
          },
          borderRadius: BorderRadius.circular(18.r),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Row(
              children: [
                Icon(
                  Icons.add_rounded,
                  color: appColors.primaryGold,
                  size: 18.sp,
                ),
                SizedBox(width: 4.w),
                Text(
                  context.l10n.importM3u,
                  style: TextStyle(
                    color: appColors.primaryGold,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPlaylistCard(
    BuildContext context,
    AppThemeColors appColors,
    PlaylistItemData playlist,
  ) {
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
          // Icon Container Box
          Container(
            width: 48.r,
            height: 48.r,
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
                playlist.icon,
                color: appColors.primaryGold,
                size: 24.sp,
              ),
            ),
          ),
          SizedBox(width: 12.w),

          // Title & Items Count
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
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  playlist.itemCount,
                  style: TextStyle(
                    color: appColors.textSecondary,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 8.w),

          // Format Tag Badge
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: appColors.primaryGold.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(6.r),
              border: Border.all(
                color: appColors.primaryGold.withValues(alpha: 0.3),
                width: 0.8,
              ),
            ),
            child: Text(
              playlist.format,
              style: TextStyle(
                color: appColors.primaryGold,
                fontSize: 10.sp,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          SizedBox(width: 10.w),

          Icon(
            Icons.chevron_right_rounded,
            color: appColors.textSecondary,
            size: 22.sp,
          ),
        ],
      ),
    );
  }
}
