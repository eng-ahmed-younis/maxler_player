import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class HeavyRotationArtist {
  final String name;
  final int songsCount;
  final String? avatarAsset;

  const HeavyRotationArtist({
    required this.name,
    required this.songsCount,
    this.avatarAsset,
  });
}

class HeavyRotationSection extends StatelessWidget {
  final List<HeavyRotationArtist> artists;
  final ValueChanged<HeavyRotationArtist>? onArtistTap;

  const HeavyRotationSection({
    super.key,
    this.artists = const [
      HeavyRotationArtist(name: 'Kroma', songsCount: 42),
      HeavyRotationArtist(name: 'Solstice', songsCount: 28),
      HeavyRotationArtist(name: 'Aura Nova', songsCount: 36),
      HeavyRotationArtist(name: 'Neon Wave', songsCount: 51),
    ],
    this.onArtistTap,
  });

  @override
  Widget build(BuildContext context) {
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
                    Icons.graphic_eq_rounded,
                    color: appColors.primaryGold,
                    size: 22.sp,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    context.l10n.heavyRotation,
                    style: TextStyle(
                      color: appColors.textPrimary,
                      fontSize: 20.sp,
                      fontWeight: AppFontWeight.bold,
                    ),
                  ),
                ],
              ),
              Text(
                context.l10n.thisMonth,
                style: TextStyle(
                  color: appColors.primaryGold,
                  fontSize: 14.sp,
                  fontWeight: AppFontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 12.h),
        SizedBox(
          height: 135.h,
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            scrollDirection: Axis.horizontal,
            itemCount: artists.length,
            separatorBuilder: (context, index) => SizedBox(width: 18.w),
            itemBuilder: (context, index) {
              final artist = artists[index];
              return _buildArtistAvatarCard(context, appColors, artist);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildArtistAvatarCard(
    BuildContext context,
    AppThemeColors appColors,
    HeavyRotationArtist artist,
  ) {
    return GestureDetector(
      onTap: () => onArtistTap?.call(artist),
      child: SizedBox(
        width: 85.w,
        child: Column(
          children: [
            Container(
              width: 76.r,
              height: 76.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: appColors.surfaceContainerLow,
                border: Border.all(
                  color: appColors.primaryGold.withValues(alpha: 0.3),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: appColors.primaryGold.withValues(alpha: 0.1),
                    blurRadius: 10,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: ClipOval(
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0xFF332B1C),
                        Color(0xFF1E1A13),
                        Color(0xFF12110E),
                      ],
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.person_rounded,
                      color: appColors.primaryGold,
                      size: 36.sp,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              artist.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: appColors.textPrimary,
                fontSize: 14.sp,
                fontWeight: AppFontWeight.bold,
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              context.l10n.songsCount(artist.songsCount.toString()),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: appColors.textSecondary,
                fontSize: 12.sp,
                fontWeight: AppFontWeight.medium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
