import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class NowPlayingAlbumCard extends StatelessWidget {
  final String formatSpec;
  final bool isPlaying;

  const NowPlayingAlbumCard({
    super.key,
    this.formatSpec = 'FLAC 96KHZ/24-BIT',
    this.isPlaying = true,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Center(
      child: Container(
        width: 320.w,
        height: 320.w,
        decoration: BoxDecoration(
          color: const Color(0xFF1B1914),
          borderRadius: BorderRadius.circular(28.r),
          border: Border.all(
            color: appColors.primaryGold.withValues(alpha: 0.35),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: appColors.primaryGold.withValues(alpha: 0.15),
              blurRadius: 30,
              spreadRadius: 2,
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.6),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Outer Concentric Golden Glow Ring
            Container(
              width: 250.w,
              height: 250.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: appColors.surfaceContainerLow,
                border: Border.all(
                  color: appColors.primaryGold.withValues(alpha: 0.15),
                  width: 1,
                ),
              ),
            ),

            // Inner Vinyl / Artwork Center Emblem Circle
            Container(
              width: 160.w,
              height: 160.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF141310),
                border: Border.all(
                  color: appColors.primaryGold.withValues(alpha: 0.6),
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
                  Icons.graphic_eq_rounded,
                  color: appColors.primaryGold,
                  size: 64.sp,
                ),
              ),
            ),

            // Small Equalizer Bars Emblem Underneath Center Circle
            Positioned(
              bottom: 48.h,
              child: Icon(
                Icons.bar_chart_rounded,
                color: appColors.primaryGold,
                size: 24.sp,
              ),
            ),

            // Bottom Right Spec Badge Pill: "FLAC 96KHZ/24-BIT"
            Positioned(
              bottom: 16.h,
              right: 16.w,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: const Color(0xFF13120E).withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(50.r),
                  border: Border.all(
                    color: appColors.primaryGold.withValues(alpha: 0.6),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.graphic_eq_rounded,
                      color: appColors.primaryGold,
                      size: 14.sp,
                    ),
                    SizedBox(width: 6.w),
                    Text(
                      formatSpec,
                      style: TextStyle(
                        color: appColors.primaryGold,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
