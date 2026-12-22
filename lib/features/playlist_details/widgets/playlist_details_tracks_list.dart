import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/database/app_database.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/widgets/fade_slide_in.dart';

class PlaylistDetailsTracksList extends StatelessWidget {
  final List<PlaylistSong> songs;
  final ValueChanged<PlaylistSong> onSongTap;
  final ValueChanged<PlaylistSong> onRemoveSongTap;

  const PlaylistDetailsTracksList({
    super.key,
    required this.songs,
    required this.onSongTap,
    required this.onRemoveSongTap,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    if (songs.isEmpty) {
      return Container(
        width: double.infinity,
        padding: EdgeInsets.all(24.r),
        decoration: BoxDecoration(
          color: appColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: appColors.outline.withValues(alpha: 0.1)),
        ),
        child: Column(
          children: [
            Icon(
              Icons.queue_music_rounded,
              size: 48.sp,
              color: appColors.textSecondary.withValues(alpha: 0.4),
            ),
            SizedBox(height: 12.h),
            Text(
              isRtl ? 'لا توجد مقاطع في هذه القائمة بعد' : 'No custom tracks added to this playlist yet',
              style: TextStyle(
                color: appColors.textSecondary,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              isRtl ? 'انقر على "إضافة مقطع" لإضافة أغاني لهذه القائمة' : 'Tap "+ Add Tracks" above to add songs to this custom playlist.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: appColors.textSecondary.withValues(alpha: 0.7),
                fontSize: 12.sp,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: songs.length,
      separatorBuilder: (context, index) => SizedBox(height: 8.h),
      itemBuilder: (context, index) {
        final song = songs[index];
        return FadeSlideIn(
          delay: Duration(milliseconds: 50 * index),
          child: Container(
            decoration: BoxDecoration(
              color: appColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(14.r),
              border: Border.all(
                color: appColors.outline.withValues(alpha: 0.1),
              ),
            ),
            child: Material(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(14.r),
              child: InkWell(
                onTap: () => onSongTap(song),
                borderRadius: BorderRadius.circular(14.r),
                child: Padding(
                  padding: EdgeInsets.all(12.r),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(10.r),
                        decoration: BoxDecoration(
                          color: appColors.primaryGold.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Icon(
                          Icons.music_note_rounded,
                          color: appColors.primaryGold,
                          size: 20.sp,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              song.title,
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
                              '${song.artist ?? "Unknown Artist"} • ${song.duration ?? "0:00"}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: appColors.textSecondary,
                                fontSize: 12.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          Icons.remove_circle_outline_rounded,
                          color: Colors.redAccent.withValues(alpha: 0.7),
                          size: 20.sp,
                        ),
                        onPressed: () => onRemoveSongTap(song),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
