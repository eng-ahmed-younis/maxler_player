import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/database/app_database.dart';
import 'package:maxler_player/core/database/usecase/get_most_played_use_case.dart';
import 'package:maxler_player/core/database/usecase/watch_favorites_use_case.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';

import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/home/domain/usecase/get_audio_tracks_use_case.dart';

class SmartCratesSection extends StatefulWidget {
  final ValueChanged<String>? onCrateTap;
  final int libraryRevision;
  final bool isGridView;

  const SmartCratesSection({
    super.key,
    this.onCrateTap,
    required this.libraryRevision,
    required this.isGridView,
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
                : mostPlayed.data
                      ?.where((stat) => ids.contains(stat.songId))
                      .length,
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

    final crates = [
      ('favorites', Icons.favorite_border_rounded, l10n.favorites, favorites),
      ('recently_added', Icons.history_rounded, l10n.recentlyAdded, recent),
      ('most_played', Icons.bar_chart_rounded, l10n.mostPlayed, mostPlayed),
      ('hi_res', Icons.graphic_eq_rounded, l10n.hiResLossless, lossless),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.smartCrates, style: Theme.of(context).textTheme.titleMedium),
        SizedBox(height: 12.h),
        LayoutBuilder(
          builder: (context, constraints) {
            final textScale = MediaQuery.textScalerOf(context).scale(14) / 14;
            final grid =
                widget.isGridView &&
                constraints.maxWidth >= 280 &&
                textScale <= 1.4;
            final gap = 10.w;

            Widget card((String, IconData, String, int?) crate) {
              final (id, icon, title, count) = crate;
              final text = Theme.of(context).textTheme;
              final details = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: text.titleSmall,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(countLabel(count), style: text.bodySmall),
                ],
              );
              final emblem = DecoratedBox(
                decoration: BoxDecoration(
                  color: appColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: SizedBox.square(
                  dimension: 36,
                  child: Icon(icon, size: 20, color: appColors.primaryGold),
                ),
              );
              final radius = BorderRadius.circular(16);
              return Material(
                color: appColors.surfaceContainerLow,
                shape: RoundedRectangleBorder(
                  borderRadius: radius,
                  side: BorderSide(
                    color: appColors.outline.withValues(alpha: 0.14),
                  ),
                ),
                child: InkWell(
                  borderRadius: radius,
                  onTap: () => widget.onCrateTap?.call(id),
                  child: Padding(
                    padding: const EdgeInsets.all(13),
                    child: grid
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              emblem,
                              const Spacer(),
                              const SizedBox(height: 10),
                              details,
                            ],
                          )
                        : Row(
                            children: [
                              emblem,
                              const SizedBox(width: 12),
                              Expanded(child: details),
                              Directionality(
                                textDirection: TextDirection.ltr,
                                child: Icon(
                                  Directionality.of(context) ==
                                          TextDirection.rtl
                                      ? Icons.chevron_left_rounded
                                      : Icons.chevron_right_rounded,
                                  color: appColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
              );
            }

            if (grid) {
              return GridView.count(
                key: const ValueKey('smart-crates-grid'),
                crossAxisCount: 2,
                mainAxisExtent:
                    138 + 56 * (textScale - 1).clamp(0.0, 0.4).toDouble(),
                crossAxisSpacing: gap,
                mainAxisSpacing: gap,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: crates.map(card).toList(),
              );
            }
            return Column(
              key: const ValueKey('smart-crates-list'),
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (index, crate) in crates.indexed) ...[
                  if (index != 0) SizedBox(height: gap),
                  card(crate),
                ],
              ],
            );
          },
        ),
      ],
    );
  }
}
