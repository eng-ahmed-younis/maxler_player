import 'package:flutter/material.dart';
import 'package:maxler_player/core/widgets/bouncy_pressable.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/videos/video_player_screen.dart';
import 'package:maxler_player/features/videos/widgets/video_options_sheet.dart';

class ContinueWatchingSection extends StatelessWidget {
  final List<LocalVideoFile> videos;
  final ValueChanged<LocalVideoFile>? onVideoTap;

  const ContinueWatchingSection({
    super.key,
    required this.videos,
    this.onVideoTap,
  });

  @override
  Widget build(BuildContext context) {
    if (videos.isEmpty) return const SizedBox.shrink();

    final appColors = context.appColors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.slideshow_rounded,
                    color: appColors.primaryGold,
                    size: 22.sp,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    context.currentLocalizations.continueWatching,
                    style: TextStyle(
                      color: appColors.textPrimary,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              Text(
                context.currentLocalizations.inProgress(videos.length.toString()),
                style: TextStyle(
                  color: appColors.primaryGold,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 12.h),
        SizedBox(
          height: 255.h,
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            scrollDirection: Axis.horizontal,
            itemCount: videos.length,
            separatorBuilder: (context, index) => SizedBox(width: 16.w),
            itemBuilder: (context, index) {
              final video = videos[index];
              return BouncyPressable(
                onTap: () {
                  if (onVideoTap != null) {
                    onVideoTap!(video);
                  } else {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => VideoPlayerScreen(videoFile: video),
                      ),
                    );
                  }
                },
                child: _buildRealVideoCard(context, appColors, video),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildRealVideoCard(
    BuildContext context,
    AppThemeColors appColors,
    LocalVideoFile video,
  ) {
    return GestureDetector(
      onTap: () {
        if (onVideoTap != null) {
          onVideoTap!(video);
        } else {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => VideoPlayerScreen(videoFile: video),
            ),
          );
        }
      },
      child: Container(
        width: 280.w,
        decoration: BoxDecoration(
          color: appColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: appColors.outline.withValues(alpha: 0.1),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 165.h,
              width: double.infinity,
              child: ClipRRect(
                borderRadius:
                    BorderRadius.vertical(top: Radius.circular(16.r)),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (video.thumbnailBytes != null)
                      Image.memory(
                        video.thumbnailBytes!,
                        fit: BoxFit.cover,
                      )
                    else if (video.thumbnailUrl != null &&
                        video.thumbnailUrl!.isNotEmpty)
                      Image.network(
                        video.thumbnailUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Color(0xFF2C271D),
                                Color(0xFF1B1914),
                                Color(0xFF100F0D),
                              ],
                            ),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.movie_creation_outlined,
                              color:
                                  appColors.primaryGold.withValues(alpha: 0.2),
                              size: 48.sp,
                            ),
                          ),
                        ),
                      )
                    else
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color(0xFF2C271D),
                              Color(0xFF1B1914),
                              Color(0xFF100F0D),
                            ],
                          ),
                        ),
                        child: Center(
                          child: Icon(
                            Icons.movie_creation_outlined,
                            color: appColors.primaryGold.withValues(alpha: 0.2),
                            size: 48.sp,
                          ),
                        ),
                      ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.4),
                            Colors.transparent,
                            Colors.black.withValues(alpha: 0.6),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 10.h,
                      left: 10.w,
                      child: Row(
                        children: video.tags.map((tag) {
                          return Container(
                            margin: EdgeInsets.only(right: 6.w),
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 4.h,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.65),
                              borderRadius: BorderRadius.circular(6.r),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.15),
                                width: 0.5,
                              ),
                            ),
                            child: Text(
                              tag,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    Positioned(
                      bottom: 10.h,
                      right: 10.w,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.75),
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Text(
                          video.durationFormatted,
                          style: TextStyle(
                            color: appColors.primaryGold,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    Center(
                      child: Container(
                        width: 50.r,
                        height: 50.r,
                        decoration: BoxDecoration(
                          color: appColors.primaryGold,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.5),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.play_arrow_rounded,
                          color: appColors.onPrimary,
                          size: 30.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(12.r),
              child: Row(
                children: [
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
                        SizedBox(height: 4.h),
                        Text(
                          '${video.resolution} • ${video.fileSizeFormatted}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: appColors.textSecondary,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () => VideoOptionsSheet.show(context, video),
                    child: Icon(
                      Icons.more_vert_rounded,
                      color: appColors.textSecondary,
                      size: 22.sp,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
