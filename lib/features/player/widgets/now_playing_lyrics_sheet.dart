import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class NowPlayingLyricsSheet extends StatelessWidget {
  final String title;
  final String artist;

  const NowPlayingLyricsSheet({
    super.key,
    this.title = 'Midnight Echoes',
    this.artist = 'Aura Nova',
  });

  static Future<void> show(
    BuildContext context, {
    String? title,
    String? artist,
  }) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => NowPlayingLyricsSheet(
        title: title ?? 'Midnight Echoes',
        artist: artist ?? 'Aura Nova',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    final lyricsVerses = [
      'In the quiet of the twilight hour,',
      'Whispers drift through city lights.',
      'Echoes of a distant melody,',
      'Fading into endless nights.',
      '',
      'Midnight Echoes in the dark,',
      'A golden spark inside the void.',
      'Dancing through the synthesizer waves,',
      'Pure acoustics, unrestrained.',
      '',
      'Aura Nova calling out my name,',
      'Transcendent horizons ahead.',
      'Bit-perfect rhythm in my heart,',
      'Where acoustic purists tread.',
    ];

    return Container(
      height: 0.75.sh,
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        border: Border.all(
          color: appColors.primaryGold.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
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

          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.subtitles_outlined,
                    color: appColors.primaryGold,
                    size: 24.sp,
                  ),
                  SizedBox(width: 10.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Synced Lyrics',
                        style: TextStyle(
                          color: appColors.textPrimary,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        '$title • $artist',
                        style: TextStyle(
                          color: appColors.textSecondary,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              IconButton(
                icon: Icon(
                  Icons.close_rounded,
                  color: appColors.textSecondary,
                ),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          Divider(
            color: appColors.outline.withValues(alpha: 0.1),
            height: 20.h,
          ),

          // Lyrics Body
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(vertical: 12.h),
              itemCount: lyricsVerses.length,
              itemBuilder: (context, index) {
                final line = lyricsVerses[index];
                if (line.isEmpty) {
                  return SizedBox(height: 16.h);
                }
                final isActiveVerse = index == 5 || index == 6;

                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 6.h),
                  child: Text(
                    line,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: isActiveVerse
                          ? appColors.primaryGold
                          : appColors.textPrimary.withValues(alpha: 0.7),
                      fontSize: isActiveVerse ? 18.sp : 15.sp,
                      fontWeight:
                          isActiveVerse ? FontWeight.w800 : FontWeight.w500,
                      height: 1.4,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
