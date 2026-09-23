import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class MusicHeaderSection extends StatelessWidget {
  final int audioCount;

  const MusicHeaderSection({
    super.key,
    required this.audioCount,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Text(
            context.l10n.musicLibrary,
            style: TextStyle(
              color: appColors.textPrimary,
              fontSize: 26.sp,
              fontWeight: AppFontWeight.bold,
              letterSpacing: -0.5,
            ),
          ),
          const Spacer(),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: appColors.primaryGold.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(
                color: appColors.primaryGold.withValues(alpha: 0.4),
                width: 1,
              ),
            ),
            child: Text(
              context.l10n.tracksAndAlbumsCount(audioCount.toString(), '142'),
              style: TextStyle(
                color: appColors.primaryGold,
                fontSize: 11.sp,
                fontWeight: AppFontWeight.semiBold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
