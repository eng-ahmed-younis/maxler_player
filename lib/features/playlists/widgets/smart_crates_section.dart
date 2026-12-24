import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/database/app_database.dart';
import 'package:maxler_player/core/database/usecase/get_most_played_use_case.dart';
import 'package:maxler_player/core/database/usecase/watch_favorites_use_case.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/home/domain/usecase/get_audio_tracks_use_case.dart';

class SmartCratesSection extends StatefulWidget {
  final ValueChanged<String>? onCrateTap;
  final int libraryRevision;

  const SmartCratesSection({
    super.key,
    this.onCrateTap,
    required this.libraryRevision,
  });

  @override
  State<SmartCratesSection> createState() => _SmartCratesSectionState();
}

class _SmartCratesSectionState extends State<SmartCratesSection> {
  late final Stream<List<Favorite>> _favorites =
      serviceLocator<WatchFavoritesUseCase>().execute();
  late final Stream<List<PlaybackStat>> _mostPlayed =
      serviceLocator<GetMostPlayedUseCase>().watch();
  late Future<List<LocalAudioTrack>> _library = _loadLibrary();

  Future<List<LocalAudioTrack>> _loadLibrary() =>
      serviceLocator<GetAudioTracksUseCase>().execute();

  @override
  void didUpdateWidget(covariant SmartCratesSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.libraryRevision != widget.libraryRevision) {
      _library = _loadLibrary();
    }
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<List<LocalAudioTrack>>(
    future: _library,
    builder: (context, library) => StreamBuilder<List<Favorite>>(
      stream: _favorites,
      builder: (context, favorites) => StreamBuilder<List<PlaybackStat>>(
        stream: _mostPlayed,
        builder: (context, mostPlayed) {
          final tracks = library.data;
          final ids = tracks?.map((track) => track.id.toString()).toSet();
          return _buildCrates(
            context,
            favorites: favorites.data?.length,
            recent: tracks?.length,
            mostPlayed: ids == null
                ? null
                : mostPlayed.data?.where((stat) => ids.contains(stat.songId)).length,
            lossless: tracks?.where((track) => track.hasLosslessFormat).length,
          );
        },
      ),
    ),
  );

  Widget _buildCrates(
    BuildContext context, {
    required int? favorites,
    required int? recent,
    required int? mostPlayed,
    required int? lossless,
  }) {
    final appColors = context.appColors;
    final l10n = context.currentLocalizations;
    String countLabel(int? count) =>
        count == null ? '—' : l10n.tracksCount(count.toString());

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header Title Row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(
                  Icons.auto_awesome_rounded,
                  color: appColors.primaryGold,
                  size: 18.sp,
                ),
                SizedBox(width: 6.w),
                Text(
                  context.currentLocalizations.smartCrates,
                  style: TextStyle(
                    color: appColors.textPrimary,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.3,
                  ),
                ),
              ],
            ),
            Text(
              context.currentLocalizations.onDeviceUpper,
              style: TextStyle(
                color: appColors.textSecondary,
                fontSize: 10.sp,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),

        // 2x2 Grid of Smart Crates
        Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: _buildSmartCrateCard(
                    appColors: appColors,
                    icon: Icons.favorite_rounded,
                    title: context.currentLocalizations.favorites,
                    subtitle: countLabel(favorites),
                    topRightWidget: Icon(
                      Icons.play_circle_outline_rounded,
                      color: appColors.textSecondary,
                      size: 22.sp,
                    ),
                    onTap: () => widget.onCrateTap?.call('favorites'),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: _buildSmartCrateCard(
                    appColors: appColors,
                    icon: Icons.bolt_rounded,
                    title: context.currentLocalizations.recentlyAdded,
                    subtitle: countLabel(recent),
                    topRightWidget: Icon(
                      Icons.play_circle_outline_rounded,
                      color: appColors.textSecondary,
                      size: 22.sp,
                    ),
                    onTap: () => widget.onCrateTap?.call('recently_added'),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            Row(
              children: [
                Expanded(
                  child: _buildSmartCrateCard(
                    appColors: appColors,
                    icon: Icons.local_fire_department_rounded,
                    title: context.currentLocalizations.mostPlayed,
                    subtitle: countLabel(mostPlayed),
                    topRightWidget: Icon(
                      Icons.play_circle_outline_rounded,
                      color: appColors.textSecondary,
                      size: 22.sp,
                    ),
                    onTap: () => widget.onCrateTap?.call('most_played'),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: _buildSmartCrateCard(
                    appColors: appColors,
                    icon: Icons.graphic_eq_rounded,
                    title: context.currentLocalizations.hiResLossless,
                    subtitle: countLabel(lossless),
                    topRightWidget: Icon(
                      Icons.play_circle_outline_rounded,
                      color: appColors.textSecondary,
                      size: 22.sp,
                    ),
                    onTap: () => widget.onCrateTap?.call('hi_res'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSmartCrateCard({
    required AppThemeColors appColors,
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget topRightWidget,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(14.r),
        decoration: BoxDecoration(
          color: appColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: appColors.outline.withValues(alpha: 0.12),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 38.r,
                  height: 38.r,
                  decoration: BoxDecoration(
                    color: appColors.surfaceContainer,
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(
                      color: appColors.primaryGold.withValues(alpha: 0.25),
                      width: 1,
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      icon,
                      color: appColors.primaryGold,
                      size: 20.sp,
                    ),
                  ),
                ),
                topRightWidget,
              ],
            ),
            SizedBox(height: 14.h),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: appColors.textPrimary,
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: appColors.textSecondary,
                fontSize: 11.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
