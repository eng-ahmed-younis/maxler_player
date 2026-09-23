import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/rtl_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

import '../../../core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class QueueItem {
  final String title;
  final String artist;
  final String duration;
  final bool isCurrentlyPlaying;

  const QueueItem({
    required this.title,
    required this.artist,
    required this.duration,
    this.isCurrentlyPlaying = false,
  });
}

class NowPlayingQueueSheet extends StatelessWidget {
  final List<QueueItem> queueItems;
  final ValueChanged<QueueItem>? onItemTap;

  const NowPlayingQueueSheet({
    super.key,
    this.queueItems = const [
      QueueItem(
        title: 'Midnight Echoes',
        artist: 'Aura Nova',
        duration: '4:02',
        isCurrentlyPlaying: true,
      ),
      QueueItem(
        title: 'Starlight Drift',
        artist: 'Neon Wave',
        duration: '3:45',
      ),
      QueueItem(
        title: 'Retrograde',
        artist: 'Solstice',
        duration: '3:18',
      ),
      QueueItem(
        title: 'Cyber Pulse',
        artist: 'Kroma',
        duration: '3:05',
      ),
      QueueItem(
        title: 'Acoustic Horizon',
        artist: 'Solstice',
        duration: '4:12',
      ),
    ],
    this.onItemTap,
  });

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => const NowPlayingQueueSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final isRtl = context.isRtl;

    return Container(
      height: 0.65.sh,
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        border: Border.all(
          color: appColors.primaryGold.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          children: [
            // Drag Handle
            SizedBox(height: 12.h),
            Container(
              width: 36.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: appColors.outline.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            SizedBox(height: 12.h),

            // Sheet Title
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.playlist_play_rounded,
                        color: appColors.primaryGold,
                        size: 24.sp,
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        isRtl
                            ? 'طابور التشغيل القادم (${queueItems.length})'
                            : 'Up Next Queue (${queueItems.length})',
                        style: TextStyle(
                          color: appColors.textPrimary,
                          fontSize: 18.sp,
                          fontWeight: AppFontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      isRtl ? 'مسح الكل' : 'Clear All',
                      style: TextStyle(
                        color: appColors.primaryGold,
                        fontSize: 12.sp,
                        fontWeight: AppFontWeight.semiBold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Divider(
              color: appColors.outline.withValues(alpha: 0.1),
              height: 16.h,
            ),

            // Queue List
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                itemCount: queueItems.length,
                separatorBuilder: (context, index) => SizedBox(height: 8.h),
                itemBuilder: (context, index) {
                  final item = queueItems[index];
                  return _buildQueueItemTile(context, appColors, item);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQueueItemTile(
    BuildContext context,
    AppThemeColors appColors,
    QueueItem item,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: item.isCurrentlyPlaying
            ? appColors.primaryGold.withValues(alpha: 0.12)
            : appColors.surfaceContainer,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: item.isCurrentlyPlaying
              ? appColors.primaryGold.withValues(alpha: 0.4)
              : Colors.transparent,
          width: 1,
        ),
      ),
      child: ListTile(
        onTap: () => onItemTap?.call(item),
        leading: Container(
          width: 40.r,
          height: 40.r,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: appColors.surfaceContainerLow,
            border: Border.all(
              color: item.isCurrentlyPlaying
                  ? appColors.primaryGold
                  : appColors.outline.withValues(alpha: 0.2),
              width: 1,
            ),
          ),
          child: Center(
            child: Icon(
              item.isCurrentlyPlaying
                  ? Icons.graphic_eq_rounded
                  : Icons.music_note_rounded,
              color: item.isCurrentlyPlaying
                  ? appColors.primaryGold
                  : appColors.textSecondary,
              size: 20.sp,
            ),
          ),
        ),
        title: Text(
          item.title,
          style: TextStyle(
            color: item.isCurrentlyPlaying
                ? appColors.primaryGold
                : appColors.textPrimary,
            fontSize: 14.sp,
            fontWeight: item.isCurrentlyPlaying ? AppFontWeight.bold : AppFontWeight.semiBold,
          ),
        ),
        subtitle: Text(
          item.artist,
          style: TextStyle(
            color: appColors.textSecondary,
            fontSize: 12.sp,
            fontWeight: AppFontWeight.regular,
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              item.duration,
              style: TextStyle(
                color: appColors.textSecondary,
                fontSize: 12.sp,
                fontWeight: AppFontWeight.medium,
              ),
            ),
            SizedBox(width: 8.w),
            Icon(
              Icons.drag_handle_rounded,
              color: appColors.textSecondary,
              size: 20.sp,
            ),
          ],
        ),
      ),
    );
  }
}
