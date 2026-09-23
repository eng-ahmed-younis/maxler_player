import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_state.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class PlaylistOptionsSheet extends StatelessWidget {
  final CustomPlaylistItemData playlist;
  final VoidCallback onPlay;
  final VoidCallback onDelete;

  const PlaylistOptionsSheet({
    super.key,
    required this.playlist,
    required this.onPlay,
    required this.onDelete,
  });

  static Future<void> show({
    required BuildContext context,
    required CustomPlaylistItemData playlist,
    required VoidCallback onPlay,
    required VoidCallback onDelete,
  }) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => PlaylistOptionsSheet(
        playlist: playlist,
        onPlay: onPlay,
        onDelete: onDelete,
      ),
    );
  }

  void _showDeleteDialog(BuildContext context) {
    final appColors = context.appColors;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: appColors.surfaceContainerLow,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24.r),
            side: BorderSide(
              color: Colors.redAccent.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          title: Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.r),
                decoration: BoxDecoration(
                  color: Colors.redAccent.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.delete_forever_rounded,
                  color: Colors.redAccent,
                  size: 22.sp,
                ),
              ),
              SizedBox(width: 10.w),
              Text(
                isRtl ? 'حذف قائمة التشغيل' : 'Delete Playlist',
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 17.sp,
                  fontWeight: AppFontWeight.bold,
                ),
              ),
            ],
          ),
          content: Text(
            isRtl
                ? 'هل أنت متأكد من حذف قائمة التشغيل "${playlist.title}"؟ لا يمكن التراجع عن هذا الإجراء.'
                : 'Are you sure you want to delete playlist "${playlist.title}"? This cannot be undone.',
            style: TextStyle(
              color: appColors.textSecondary,
              fontSize: 13.sp,
              height: 1.4,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(
                isRtl ? 'إلغاء' : 'Cancel',
                style: TextStyle(color: appColors.textSecondary),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext); // close dialog
                Navigator.pop(context); // close sheet
                onDelete();
              },
              child: Text(
                isRtl ? 'حذف' : 'Delete',
                style: const TextStyle(
                  color: Colors.redAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Container(
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
        border: Border.all(
          color: appColors.primaryGold.withValues(alpha: 0.25),
          width: 1,
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 20.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Drag Handle
              Center(
                child: Container(
                  width: 38.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: appColors.outline.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              SizedBox(height: 16.h),

              // Playlist Preview Header Card
              Container(
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  color: appColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: appColors.outline.withValues(alpha: 0.12),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 52.r,
                      height: 52.r,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: playlist.thumbnailGradient,
                        ),
                        border: Border.all(
                          color: appColors.primaryGold.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Center(
                        child: Icon(
                          playlist.thumbnailIcon,
                          color: appColors.primaryGold,
                          size: 26.sp,
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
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
                              fontSize: 16.sp,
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
                              fontSize: 12.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16.h),

              // Play Action Card
              Material(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(16.r),
                child: InkWell(
                  onTap: () {
                    Navigator.pop(context);
                    onPlay();
                  },
                  borderRadius: BorderRadius.circular(16.r),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
                    decoration: BoxDecoration(
                      color: appColors.primaryGold.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(
                        color: appColors.primaryGold.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 36.r,
                          height: 36.r,
                          decoration: BoxDecoration(
                            color: appColors.primaryGold,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Icon(
                              Icons.play_arrow_rounded,
                              color: Colors.black,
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
                                isRtl ? 'تشغيل القائمة' : 'Play Playlist',
                                style: TextStyle(
                                  color: appColors.primaryGold,
                                  fontSize: 15.sp,
                                  fontWeight: AppFontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 1.h),
                              Text(
                                isRtl ? 'بدء تشغيل مقاطع القائمة' : 'Start playing playlist tracks',
                                style: TextStyle(
                                  color: appColors.primaryGold.withValues(alpha: 0.75),
                                  fontSize: 11.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 12.h),

              // Export / Backup M3U Card
              Material(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(16.r),
                child: InkWell(
                  onTap: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          isRtl
                              ? 'تم تصدير القائمة إلى ملف .M3U بنجاح'
                              : 'Exported "${playlist.title}" to .M3U file',
                        ),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  borderRadius: BorderRadius.circular(16.r),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
                    decoration: BoxDecoration(
                      color: appColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(
                        color: appColors.outline.withValues(alpha: 0.12),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 36.r,
                          height: 36.r,
                          decoration: BoxDecoration(
                            color: appColors.primaryGold.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.file_download_outlined,
                              color: appColors.primaryGold,
                              size: 20.sp,
                            ),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isRtl ? 'تصدير كملف M3U' : 'Export as .M3U File',
                                style: TextStyle(
                                  color: appColors.textPrimary,
                                  fontSize: 14.sp,
                                  fontWeight: AppFontWeight.semiBold,
                                ),
                              ),
                              SizedBox(height: 1.h),
                              Text(
                                isRtl ? 'حفظ النسخة الاحتياطية في التخزين' : 'Save local playlist backup',
                                style: TextStyle(
                                  color: appColors.textSecondary,
                                  fontSize: 11.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 12.h),

              // Delete Playlist Card
              Material(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(16.r),
                child: InkWell(
                  onTap: () => _showDeleteDialog(context),
                  borderRadius: BorderRadius.circular(16.r),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
                    decoration: BoxDecoration(
                      color: Colors.redAccent.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(
                        color: Colors.redAccent.withValues(alpha: 0.25),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 36.r,
                          height: 36.r,
                          decoration: BoxDecoration(
                            color: Colors.redAccent.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.delete_outline_rounded,
                              color: Colors.redAccent,
                              size: 20.sp,
                            ),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isRtl ? 'حذف قائمة التشغيل' : 'Delete Playlist',
                                style: TextStyle(
                                  color: Colors.redAccent,
                                  fontSize: 14.sp,
                                  fontWeight: AppFontWeight.semiBold,
                                ),
                              ),
                              SizedBox(height: 1.h),
                              Text(
                                isRtl ? 'إزالة هذه القائمة من التخزين' : 'Remove playlist from local library',
                                style: TextStyle(
                                  color: Colors.redAccent.withValues(alpha: 0.7),
                                  fontSize: 11.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
