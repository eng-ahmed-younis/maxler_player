import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class MediaCategoryItemData {
  final String title;
  final List<String> primaryBadges;
  final List<String> secondaryBadges;
  final String description;
  final String actionLabel;
  final IconData icon;

  const MediaCategoryItemData({
    required this.title,
    required this.primaryBadges,
    required this.secondaryBadges,
    required this.description,
    required this.actionLabel,
    required this.icon,
  });
}

class HomeMediaCategoriesSection extends StatelessWidget {
  final ValueChanged<MediaCategoryItemData>? onCategoryActionTap;

  const HomeMediaCategoriesSection({
    super.key,
    this.onCategoryActionTap,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    final categories = [
      MediaCategoryItemData(
        title: context.currentLocalizations.musicAudioTracks,
        primaryBadges: ['FLAC', 'DSD'],
        secondaryBadges: ['MP3'],
        description: context.currentLocalizations.musicAudioDesc,
        actionLabel: context.currentLocalizations.indexAudio,
        icon: Icons.headphones_rounded,
      ),
      MediaCategoryItemData(
        title: context.currentLocalizations.moviesVideoDeck,
        primaryBadges: ['HDR10', 'MKV'],
        secondaryBadges: ['MP4'],
        description: context.currentLocalizations.moviesVideoDesc,
        actionLabel: context.currentLocalizations.browseVideos,
        icon: Icons.movie_creation_outlined,
      ),
      MediaCategoryItemData(
        title: context.currentLocalizations.playlistsQueue,
        primaryBadges: ['M3U', 'M3U8'],
        secondaryBadges: [],
        description: context.currentLocalizations.playlistsQueueDesc,
        actionLabel: context.currentLocalizations.importM3u,
        icon: Icons.queue_music_rounded,
      ),
      MediaCategoryItemData(
        title: context.currentLocalizations.voiceNotesSpokenWord,
        primaryBadges: ['M4B', 'OPUS'],
        secondaryBadges: [],
        description: context.currentLocalizations.voiceNotesDesc,
        actionLabel: context.currentLocalizations.exploreAction,
        icon: Icons.mic_none_rounded,
      ),
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.currentLocalizations.mediaCategories,
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.3,
                ),
              ),
              Text(
                context.currentLocalizations.readyForIndexing,
                style: TextStyle(
                  color: appColors.textSecondary,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: categories.length,
            separatorBuilder: (context, index) => SizedBox(height: 12.h),
            itemBuilder: (context, index) {
              final item = categories[index];
              return _buildCategoryCard(context, appColors, item);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(
    BuildContext context,
    AppThemeColors appColors,
    MediaCategoryItemData item,
  ) {
    return Container(
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: appColors.outline.withValues(alpha: 0.12),
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48.r,
            height: 48.r,
            decoration: BoxDecoration(
              color: appColors.surfaceContainer,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: appColors.primaryGold.withValues(alpha: 0.25),
                width: 1,
              ),
            ),
            child: Icon(
              item.icon,
              color: appColors.primaryGold,
              size: 24.sp,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: TextStyle(
                    color: appColors.textPrimary,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 6.h),
                Wrap(
                  spacing: 6.w,
                  runSpacing: 4.h,
                  children: [
                    ...item.primaryBadges.map(
                      (tag) => _buildBadge(
                        appColors: appColors,
                        tag: tag,
                        isPrimary: true,
                      ),
                    ),
                    ...item.secondaryBadges.map(
                      (tag) => _buildBadge(
                        appColors: appColors,
                        tag: tag,
                        isPrimary: false,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6.h),
                Text(
                  item.description,
                  style: TextStyle(
                    color: appColors.textSecondary,
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w400,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          _buildActionButton(
            appColors: appColors,
            label: item.actionLabel,
            onTap: () => onCategoryActionTap?.call(item),
          ),
        ],
      ),
    );
  }

  Widget _buildBadge({
    required AppThemeColors appColors,
    required String tag,
    required bool isPrimary,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: isPrimary
            ? appColors.primaryGold.withValues(alpha: 0.18)
            : appColors.surfaceContainer,
        borderRadius: BorderRadius.circular(4.r),
        border: Border.all(
          color: isPrimary
              ? appColors.primaryGold.withValues(alpha: 0.4)
              : appColors.outline.withValues(alpha: 0.2),
          width: 0.8,
        ),
      ),
      child: Text(
        tag,
        style: TextStyle(
          color: isPrimary ? appColors.primaryGold : appColors.textSecondary,
          fontSize: 10.sp,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required AppThemeColors appColors,
    required String label,
    VoidCallback? onTap,
  }) {
    return Container(
      height: 34.h,
      decoration: BoxDecoration(
        color: appColors.primaryGold.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(17.r),
        border: Border.all(
          color: appColors.primaryGold.withValues(alpha: 0.4),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(17.r),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(17.r),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Center(
              child: Text(
                label,
                style: TextStyle(
                  color: appColors.primaryGold,
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
