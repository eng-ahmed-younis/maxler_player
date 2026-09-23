import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/widgets/marquee_text.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class NowPlayingTrackInfo extends StatelessWidget {
  final String title;
  final String artist;
  final String album;
  final String badgeText;
  final bool isFavorite;
  final VoidCallback? onFavoriteToggle;

  const NowPlayingTrackInfo({
    super.key,
    this.title = 'Midnight Echoes',
    this.artist = 'Aura Nova',
    this.album = 'Transcendent Horizons',
    this.badgeText = 'LOSSLESS',
    this.isFavorite = true,
    this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Track Metadata Column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 32.h,
                        child: MarqueeText(
                          text: title,
                          isPlaying: true,
                          style: TextStyle(
                            color: appColors.textPrimary,
                            fontSize: 24.sp,
                            fontWeight: AppFontWeight.bold,
                            letterSpacing: -0.5,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10.w),

                    // LOSSLESS Badge Pill
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                      decoration: BoxDecoration(
                        color: appColors.primaryGold.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(
                          color: appColors.primaryGold.withValues(alpha: 0.5),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        badgeText.isNotEmpty ? badgeText : context.l10n.losslessBadge,
                        style: TextStyle(
                          color: appColors.primaryGold,
                          fontSize: 10.sp,
                          fontWeight: AppFontWeight.extraBold,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6.h),
                SizedBox(
                  height: 20.h,
                  child: MarqueeText(
                    text: '$artist — $album',
                    isPlaying: true,
                    style: TextStyle(
                      color: appColors.textSecondary,
                      fontSize: 14.sp,
                      fontWeight: AppFontWeight.medium,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 12.w),

          // Favorite Heart Button
          GestureDetector(
            onTap: onFavoriteToggle,
            child: Container(
              width: 46.r,
              height: 46.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: appColors.surfaceContainerLow,
                border: Border.all(
                  color: isFavorite
                      ? appColors.primaryGold
                      : appColors.outline.withValues(alpha: 0.2),
                  width: 1.5,
                ),
                boxShadow: isFavorite
                    ? [
                        BoxShadow(
                          color: appColors.primaryGold.withValues(alpha: 0.25),
                          blurRadius: 10,
                        ),
                      ]
                    : null,
              ),
              child: Center(
                child: Icon(
                  isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  color: isFavorite ? appColors.primaryGold : appColors.textSecondary,
                  size: 22.sp,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
