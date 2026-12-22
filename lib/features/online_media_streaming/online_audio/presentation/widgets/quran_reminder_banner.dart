import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/widgets/bouncy_pressable.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/bloc/online_music_bloc.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/bloc/online_music_event.dart';

class QuranReminderBanner extends StatelessWidget {
  const QuranReminderBanner({super.key});

  static const List<Map<String, String>> _quranicVerses = [
    {
      'verse': 'أَلَا بِذِكْرِ اللَّهِ تَطْمَئِنُّ الْقُلُوبُ',
      'surah': 'سورة الرعد • الآية 28',
    },
    {
      'verse': 'وَنُنَزِّلُ مِنَ الْقُرْآنِ مَا هُوَ شِفَاءٌ وَرَحْمَةٌ لِلْمُؤْمِنِينَ',
      'surah': 'سورة الإسراء • الآية 82',
    },
    {
      'verse': 'إِنَّ هَٰذَا الْقُرْآنَ يَهْدِي لِلَّتِي هِيَ أَقْوَمُ',
      'surah': 'سورة الإسراء • الآية 9',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final verseData = _quranicVerses[0];

    return BouncyPressable(
      onTap: () {
        context
            .read<OnlineMusicBloc>()
            .add(const SearchOnlineTracks('Quran'));
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 14.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22.r),
          gradient: LinearGradient(
            colors: [
              appColors.primaryGold.withValues(alpha: 0.2),
              appColors.surfaceContainerHigh,
              appColors.surfaceContainerLow,
            ],
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
          ),
          border: Border.all(
            color: appColors.primaryGold.withValues(alpha: 0.35),
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: appColors.primaryGold.withValues(alpha: 0.08),
              blurRadius: 16,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Row(
          children: [
            // Crescent & Quran Icon Badge
            Container(
              width: 48.r,
              height: 48.r,
              decoration: BoxDecoration(
                color: appColors.primaryGold.withValues(alpha: 0.15),
                shape: BoxShape.circle,
                border: Border.all(
                  color: appColors.primaryGold.withValues(alpha: 0.4),
                  width: 1.2,
                ),
              ),
              child: Icon(
                Icons.menu_book_rounded,
                color: appColors.primaryGold,
                size: 24.sp,
              ),
            ),
            SizedBox(width: 14.w),

            // Verse Text & Surah Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.nights_stay_rounded,
                        color: appColors.primaryGold,
                        size: 13.sp,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        context.currentLocalizations.quranRecitationsAndListening,
                        style: TextStyle(
                          color: appColors.primaryGold,
                          fontSize: 11.5.sp,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    '«${verseData['verse']}»',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: appColors.textPrimary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    '${verseData['surah']} • اضغط للاستماع للتلاوات',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: appColors.textSecondary,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            // Play Icon Arrow
            SizedBox(width: 8.w),
            Container(
              width: 32.r,
              height: 32.r,
              decoration: BoxDecoration(
                color: appColors.primaryGold,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.play_arrow_rounded,
                color: Colors.black,
                size: 22.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
