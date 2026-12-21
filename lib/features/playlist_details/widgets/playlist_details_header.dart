import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_state.dart';

class PlaylistDetailsHeader extends StatelessWidget {
  final CustomPlaylistItemData playlist;
  final int songCount;
  final VoidCallback? onPlayAllTap;
  final VoidCallback? onAddTracksTap;

  const PlaylistDetailsHeader({
    super.key,
    required this.playlist,
    required this.songCount,
    this.onPlayAllTap,
    this.onAddTracksTap,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    final gradientColors = (playlist.thumbnailGradient.length >= 2)
        ? playlist.thumbnailGradient
        : const [Color(0xFF2C2214), Color(0xFF14100B)];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Playlist Cover Thumbnail Box
        Container(
          width: 110.r,
          height: 110.r,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.r),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: gradientColors,
            ),
            border: Border.all(
              color: appColors.primaryGold.withValues(alpha: 0.4),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: appColors.primaryGold.withValues(alpha: 0.2),
                blurRadius: 16,
              ),
            ],
          ),
          child: Center(
            child: Icon(
              playlist.thumbnailIcon,
              color: appColors.primaryGold,
              size: 48.sp,
            ),
          ),
        ),
        SizedBox(height: 14.h),

        // Title & Track Count Info
        Text(
          playlist.title,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: appColors.textPrimary,
            fontSize: 22.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          '$songCount ${isRtl ? 'مقاطع' : 'tracks'} • Custom Collection',
          style: TextStyle(
            color: appColors.primaryGold,
            fontSize: 13.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 16.h),

        // Action Buttons Row (Play All & Add Tracks)
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              onPressed: songCount > 0 ? onPlayAllTap : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: appColors.primaryGold,
                foregroundColor: Colors.black,
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14.r),
                ),
              ),
              icon: const Icon(Icons.play_arrow_rounded, color: Colors.black),
              label: Text(
                isRtl ? 'تشغيل الكل' : 'Play All',
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w700),
              ),
            ),
            SizedBox(width: 12.w),
            OutlinedButton.icon(
              onPressed: onAddTracksTap,
              style: OutlinedButton.styleFrom(
                foregroundColor: appColors.primaryGold,
                side: BorderSide(color: appColors.primaryGold),
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14.r),
                ),
              ),
              icon: const Icon(Icons.add_rounded),
              label: Text(
                isRtl ? 'إضافة مقطع' : 'Add Tracks',
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
