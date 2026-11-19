import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:on_audio_query/on_audio_query.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/widgets/animated_equalizer_bars.dart';
import 'package:maxler_player/core/widgets/marquee_text.dart';
import 'package:maxler_player/features/music/widgets/music_track_options_sheet.dart';


class MusicTrackCard extends StatelessWidget {
  final AppThemeColors appColors;
  final LocalAudioTrack track;
  final bool isActive;
  final bool isPlaying;
  final int? playCount;
  final VoidCallback onTap;

  const MusicTrackCard({
    super.key,
    required this.appColors,
    required this.track,
    required this.isActive,
    this.isPlaying = false,
    this.playCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(14.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14.r),
        splashColor: appColors.primaryGold.withValues(alpha: 0.18),
        highlightColor: appColors.primaryGold.withValues(alpha: 0.08),
        child: Ink(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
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
          child: Row(
            children: [
              SizedBox(
                width: 50.r,
                height: 50.r,
                child: Stack(
                  children: [
                    QueryArtworkWidget(
                      id: track.id,
                      type: ArtworkType.AUDIO,
                      artworkQuality: FilterQuality.high,
                      artworkBorder: BorderRadius.circular(10.r),
                      nullArtworkWidget: Container(
                        width: double.infinity,
                        height: double.infinity,
                        decoration: BoxDecoration(
                          color: appColors.surfaceContainer,
                          borderRadius: BorderRadius.circular(10.r),
                          border: Border.all(
                            color: isActive
                                ? appColors.primaryGold.withValues(alpha: 0.5)
                                : appColors.outline.withValues(alpha: 0.1),
                            width: 1,
                          ),
                        ),
                        child: Center(
                          child: Icon(
                            Icons.music_note_rounded,
                            color: appColors.primaryGold.withValues(alpha: 0.5),
                            size: 24.sp,
                          ),
                        ),
                      ),
                    ),
                    if (isActive)
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.65),
                          borderRadius: BorderRadius.circular(10.r),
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
                                  height: 22.h,
                                  barCount: 4,
                                )
                              : Icon(
                                  Icons.pause_circle_filled_rounded,
                                  color: appColors.primaryGold,
                                  size: 24.sp,
                                ),
                        ),
                      ),
                  ],
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: SizedBox(
                            height: 22.h,
                            child: MarqueeText(
                              text: track.title,
                              isPlaying: true,
                              style: TextStyle(
                                color: isActive
                                    ? appColors.primaryGold
                                    : appColors.textPrimary,
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        if (isActive) ...[
                          SizedBox(width: 6.w),
                          isPlaying
                              ? AnimatedEqualizerBars(
                                  isPlaying: true,
                                  color: appColors.primaryGold,
                                  height: 12.h,
                                  barCount: 3,
                                  barWidth: 2.0,
                                  spacing: 1.5,
                                )
                              : Icon(
                                  Icons.pause_rounded,
                                  color: appColors.primaryGold,
                                  size: 14.sp,
                                ),
                        ],
                      ],
                    ),
                    SizedBox(height: 2.h),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            '${track.artist} • ${track.album}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: appColors.textSecondary,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        if (playCount != null) ...[
                          SizedBox(width: 6.w),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 6.w,
                              vertical: 1.h,
                            ),
                            decoration: BoxDecoration(
                              color: appColors.primaryGold.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(4.r),
                              border: Border.all(
                                color: appColors.primaryGold.withValues(alpha: 0.3),
                                width: 0.5,
                              ),
                            ),
                            child: Text(
                              '$playCount ${playCount == 1 ? 'play' : 'plays'}',
                              style: TextStyle(
                                color: appColors.primaryGold,
                                fontSize: 9.sp,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              Text(
                _formatDurationMs(track.durationMs),
                style: TextStyle(
                  color: appColors.textSecondary,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              SizedBox(width: 8.w),
              GestureDetector(
                onTap: () => MusicTrackOptionsSheet.show(context, track),
                child: Padding(
                  padding: EdgeInsets.all(4.r),
                  child: Icon(
                    Icons.more_vert_rounded,
                    color: appColors.textSecondary,
                    size: 22.sp,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDurationMs(int ms) {
    final d = Duration(milliseconds: ms);
    final minutes = d.inMinutes.remainder(60).toString();
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}
