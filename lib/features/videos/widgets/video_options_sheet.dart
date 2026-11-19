import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/features/videos/video_player_screen.dart';
import 'package:share_plus/share_plus.dart';

class VideoOptionsSheet extends StatelessWidget {
  final LocalVideoFile video;

  const VideoOptionsSheet({super.key, required this.video});

  static Future<void> show(BuildContext context, LocalVideoFile video) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => VideoOptionsSheet(video: video),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Container(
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
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 12.h),
            Container(
              width: 36.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: appColors.outline.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            SizedBox(height: 16.h),

            // Video Header Preview
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                children: [
                  Container(
                    width: 56.r,
                    height: 44.r,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.r),
                      color: appColors.surfaceContainer,
                      border: Border.all(
                        color: appColors.primaryGold.withValues(alpha: 0.3),
                        width: 1,
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.play_circle_fill_rounded,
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
                          video.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: appColors.textPrimary,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          '${video.resolution} • ${video.fileSizeFormatted} • ${video.durationFormatted}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: appColors.textSecondary,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Divider(
              color: appColors.outline.withValues(alpha: 0.1),
              height: 20.h,
            ),

            // Options List
            ListTile(
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => VideoPlayerScreen(videoFile: video),
                  ),
                );
              },
              leading: Icon(
                Icons.play_arrow_rounded,
                color: appColors.primaryGold,
                size: 22.sp,
              ),
              title: Text(
                context.currentLocalizations.playVideo,
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            ListTile(
              onTap: () async {
                Navigator.pop(context);
                try {
                  final path = video.path;
                  if (path.startsWith('http://') ||
                      path.startsWith('https://')) {
                    await SharePlus.instance
                        .share(ShareParams(uri: Uri.parse(path)));
                  } else {
                    await SharePlus.instance.share(
                      ShareParams(files: [XFile(path)], text: video.title),
                    );
                  }
                } catch (e) {
                  // handle error
                }
              },
              leading: Icon(
                Icons.share_rounded,
                color: appColors.primaryGold,
                size: 22.sp,
              ),
              title: Text(
                context.currentLocalizations.shareVideo,
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            ListTile(
              onTap: () {
                Navigator.pop(context);
                _showRenameDialog(context, video);
              },
              leading: Icon(
                Icons.edit_rounded,
                color: appColors.primaryGold,
                size: 22.sp,
              ),
              title: Text(
                context.currentLocalizations.renameVideo,
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            ListTile(
              onTap: () {
                Navigator.pop(context);
                _showDeleteDialog(context, video);
              },
              leading: Icon(
                Icons.delete_outline_rounded,
                color: Colors.redAccent,
                size: 22.sp,
              ),
              title: Text(
                context.currentLocalizations.deleteVideo,
                style: TextStyle(
                  color: Colors.redAccent,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            ListTile(
              onTap: () {
                Navigator.pop(context);
              },
              leading: Icon(
                Icons.info_outline_rounded,
                color: appColors.textSecondary,
                size: 22.sp,
              ),
              title: Text(
                video.path,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: appColors.textSecondary,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }

  void _showRenameDialog(BuildContext context, LocalVideoFile video) {
    final controller = TextEditingController(text: video.title);
    final appColors = context.appColors;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: appColors.surfaceContainerLow,
          title: Text(
            context.currentLocalizations.renameVideo,
            style: TextStyle(color: appColors.textPrimary),
          ),
          content: TextField(
            controller: controller,
            style: TextStyle(color: appColors.textPrimary),
            decoration: InputDecoration(
              hintText: context.currentLocalizations.enterNewName,
              hintStyle: TextStyle(color: appColors.textSecondary),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: appColors.outline),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: appColors.primaryGold),
              ),
            ),
            autofocus: true,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(
                context.currentLocalizations.cancel,
                style: TextStyle(color: appColors.textSecondary),
              ),
            ),
            TextButton(
              onPressed: () {
                final newName = controller.text.trim();
                if (newName.isNotEmpty && newName != video.title) {
                  serviceLocator<HomeBloc>().add(
                    HomeEvent.renameVideo(video: video, newName: newName),
                  );
                }
                Navigator.pop(dialogContext);
              },
              child: Text(
                context.currentLocalizations.rename,
                style: TextStyle(color: appColors.primaryGold),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showDeleteDialog(BuildContext context, LocalVideoFile video) {
    final appColors = context.appColors;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: appColors.surfaceContainerLow,
          title: Text(
            context.currentLocalizations.deleteVideo,
            style: TextStyle(color: appColors.textPrimary),
          ),
          content: Text(
            isRtl
                ? 'هل أنت أحدث من التأكد من حذف "${video.title}" من ذاكرة الجهاز؟ لا يمكن التراجع عن هذا الإجراء.'
                : 'Are you sure you want to delete "${video.title}" from device storage? This cannot be undone.',
            style: TextStyle(color: appColors.textSecondary, fontSize: 13.sp),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(
                context.currentLocalizations.cancel,
                style: TextStyle(color: appColors.textSecondary),
              ),
            ),
            TextButton(
              onPressed: () {
                serviceLocator<HomeBloc>().add(
                  HomeEvent.deleteVideo(video: video),
                );
                Navigator.pop(dialogContext);
              },
              child: Text(
                context.currentLocalizations.delete,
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
}
