import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:on_audio_query/on_audio_query.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/widgets/animated_equalizer_bars.dart';
import 'package:maxler_player/core/widgets/marquee_text.dart';
import 'package:maxler_player/features/music/widgets/music_track_options_sheet.dart';

class MusicGridTrackCard extends StatelessWidget {
  final AppThemeColors appColors;
  final LocalAudioTrack track;
  final bool isActive;
  final bool isPlaying;
  final VoidCallback onTap;

  const MusicGridTrackCard({
    super.key,
    required this.appColors,
    required this.track,
    required this.isActive,
    this.isPlaying = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isActive
            ? appColors.primaryGold.withValues(alpha: isPlaying ? 0.12 : 0.08)
            : appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: isActive
              ? appColors.primaryGold.withValues(alpha: isPlaying ? 0.5 : 0.3)
              : appColors.outline.withValues(alpha: 0.1),
          width: isActive && isPlaying ? 1.5 : 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(14.r),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    QueryArtworkWidget(
                      id: track.id,
                      type: ArtworkType.AUDIO,
                      artworkQuality: FilterQuality.high,
                      artworkBorder: BorderRadius.vertical(top: Radius.circular(14.r)),
                      nullArtworkWidget: Container(
                        decoration: BoxDecoration(
                          color: appColors.surfaceContainer,
                          borderRadius: BorderRadius.vertical(top: Radius.circular(14.r)),
                        ),
                        child: Center(
                          child: Icon(
                            Icons.music_note_rounded,
                            color: appColors.primaryGold.withValues(alpha: 0.5),
                            size: 32.sp,
                          ),
                        ),
                      ),
                    ),
                    if (isActive)
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.65),
                          borderRadius: BorderRadius.vertical(top: Radius.circular(14.r)),
                          border: Border.all(
                            color: appColors.primaryGold.withValues(alpha: 0.5),
                            width: 1,
                          ),
                        ),
                        child: Center(
                          child: isPlaying
                              ? AnimatedEqualizerBars(
                                  isPlaying: true,
                                  color: appColors.primaryGold,
                                  height: 32.h,
                                  barCount: 5,
                                  barWidth: 3.5,
                                  spacing: 3.0,
                                )
                              : Icon(
                                  Icons.pause_circle_filled_rounded,
                                  color: appColors.primaryGold,
                                  size: 32.sp,
                                ),
                        ),
                      ),
                    Positioned(
                      top: 6.r,
                      right: 6.r,
                      child: GestureDetector(
                        onTap: () => MusicTrackOptionsSheet.show(context, track),
                        child: Container(
                          padding: EdgeInsets.all(4.r),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.6),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.more_vert_rounded,
                            color: Colors.white,
                            size: 16.sp,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.all(8.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: isActive
                              ? SizedBox(
                                  height: 18.h,
                                  child: MarqueeText(
                                    text: track.title,
                                    isPlaying: isPlaying,
                                    style: TextStyle(
                                      color: appColors.primaryGold,
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                )
                              : Text(
                                  track.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: isActive
                                        ? appColors.primaryGold
                                        : appColors.textPrimary,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                        ),
                        if (isActive && isPlaying) ...[
                          SizedBox(width: 4.w),
                          AnimatedEqualizerBars(
                            isPlaying: true,
                            color: appColors.primaryGold,
                            height: 10.h,
                            barCount: 3,
                            barWidth: 2.0,
                            spacing: 1.5,
                          ),
                        ],
                      ],
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      track.artist,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: appColors.textSecondary,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
