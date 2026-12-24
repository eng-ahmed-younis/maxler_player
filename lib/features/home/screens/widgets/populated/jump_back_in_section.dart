import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/widgets/animated_equalizer_bars.dart';
import 'package:maxler_player/core/widgets/bouncy_pressable.dart';
import 'package:maxler_player/core/widgets/audio_track_artwork.dart';

class JumpBackInSection extends StatelessWidget {
  final List<LocalAudioTrack> tracks;
  final ValueChanged<LocalAudioTrack>? onTrackTap;
  final VoidCallback? onSeeAllTap;

  const JumpBackInSection({
    super.key,
    required this.tracks,
    this.onTrackTap,
    this.onSeeAllTap,
  });

  @override
  Widget build(BuildContext context) {
    if (tracks.isEmpty) return const SizedBox.shrink();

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
                    Icons.history_rounded,
                    color: appColors.primaryGold,
                    size: 22.sp,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    context.currentLocalizations.jumpBackIn,
                    style: TextStyle(
                      color: appColors.textPrimary,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  AnimatedEqualizerBars(
                    isPlaying: true,
                    color: appColors.primaryGold,
                    height: 14.h,
                    barCount: 4,
                  ),
                ],
              ),
              BouncyPressable(
                onTap: onSeeAllTap,
                child: Text(
                  context.currentLocalizations.seeAll,
                  style: TextStyle(
                    color: appColors.primaryGold,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 12.h),
        SizedBox(
          height: 230.h,
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            scrollDirection: Axis.horizontal,
            itemCount: tracks.length,
            separatorBuilder: (context, index) => SizedBox(width: 14.w),
            itemBuilder: (context, index) {
              final track = tracks[index];
              return BouncyPressable(
                onTap: () => onTrackTap?.call(track),
                child: _buildRealAudioCard(context, appColors, track),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildRealAudioCard(
    BuildContext context,
    AppThemeColors appColors,
    LocalAudioTrack track,
  ) {
    return GestureDetector(
      onTap: () => onTrackTap?.call(track),
      child: SizedBox(
        width: 155.w,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 155.w,
              height: 155.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                color: appColors.surfaceContainerLow,
                border: Border.all(
                  color: appColors.outline.withValues(alpha: 0.1),
                  width: 1,
                ),
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16.r),
                    child: AudioTrackArtwork(
                      track: track,
                      size: 155.w,
                      placeholder: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              appColors.audioCardGradientStart,
                              appColors.audioCardGradientMid,
                              appColors.audioCardGradientEnd,
                            ],
                          ),
                        ),
                        child: Center(
                          child: Icon(
                            Icons.music_note_rounded,
                            color: appColors.primaryGold.withValues(
                              alpha: 0.25,
                            ),
                            size: 52.sp,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 10.h,
                    left: 10.w,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.75),
                        borderRadius: BorderRadius.circular(6.r),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.1),
                          width: 0.5,
                        ),
                      ),
                      child: Text(
                        track.fileFormat.toUpperCase(),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 10.h,
                    right: 10.w,
                    child: Container(
                      width: 42.r,
                      height: 42.r,
                      decoration: BoxDecoration(
                        color: appColors.primaryGold,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.4),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Transform.flip(
                        flipX: Directionality.of(context) == TextDirection.rtl,
                        child: Icon(
                          Icons.play_arrow_rounded,
                          color: appColors.onPrimary,
                          size: 28.sp,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10.h),
            Text(
              track.title,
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
              track.artist,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: appColors.textSecondary,
                fontSize: 13.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
