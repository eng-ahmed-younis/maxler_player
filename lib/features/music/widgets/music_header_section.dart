import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class MusicHeaderSection extends StatelessWidget {
  final int audioCount;
  final int? albumCount;

  const MusicHeaderSection({
    super.key,
    required this.audioCount,
    this.albumCount,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final displayAlbumCount = albumCount ?? 0;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        // Aligns text children along their alphabetic text baseline so different font sizes align at the bottom of the letters.
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Text(
            context.currentLocalizations.musicLibrary,
            style: TextStyle(
              color: appColors.textPrimary,
              fontSize: 26.sp,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.5,
            ),
          ),
          const Spacer(),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: appColors.primaryGold.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(
                color: appColors.primaryGold.withValues(alpha: 0.4),
                width: 1,
              ),
            ),
            child: Text(
              context.currentLocalizations.tracksAndAlbumsCount(
                audioCount.toString(),
                displayAlbumCount.toString(),
              ),
              style: TextStyle(
                color: appColors.primaryGold,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
