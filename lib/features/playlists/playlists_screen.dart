import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/widgets/fade_slide_in.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_bloc.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_event.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_state.dart';
import 'package:maxler_player/features/playlists/widgets/widgets.dart';

class PlaylistsScreen extends StatelessWidget {
  const PlaylistsScreen({super.key});

  Future<void> _handleNewPlaylist(
    BuildContext context,
    PlaylistsBloc bloc,
  ) async {
    final result = await CreatePlaylistBottomSheet.show(context: context);
    if (result != null) {
      bloc.add(
        PlaylistsEvent.createPlaylist(
          name: result.name,
          initialTracks: result.selectedTracks,
        ),
      );
    }
  }

  Future<void> _chooseSort(BuildContext context, PlaylistsBloc bloc) async {
    final l10n = context.currentLocalizations;
    final choice = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final (id, title, icon) in [
              ('dateAdded', l10n.sortDateAdded, Icons.calendar_today_outlined),
              ('title', l10n.sortTitle, Icons.sort_by_alpha_rounded),
            ])
              ListTile(
                leading: Icon(icon),
                title: Text(title),
                selected: id == bloc.state.currentSortType,
                onTap: () => Navigator.of(context).pop(id),
              ),
          ],
        ),
      ),
    );
    if (context.mounted && choice != null) {
      bloc.add(PlaylistsEvent.selectSortOrder(sortType: choice));
    }
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return BlocBuilder<PlaylistsBloc, PlaylistsState>(
      builder: (context, state) {
        final playlistsBloc = context.read<PlaylistsBloc>();
        final l10n = context.currentLocalizations;
        final byTitle = state.currentSortType == 'title';
        final playlists = byTitle
            ? ([...state.customPlaylists]..sort(
                (a, b) =>
                    a.title.toLowerCase().compareTo(b.title.toLowerCase()),
              ))
            : state.customPlaylists;

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Actions Row (Sort | View | + New Playlist)
              PlaylistsHeaderActions(
                currentSortType: byTitle ? l10n.sortTitle : l10n.sortDateAdded,
                onSortTap: () => _chooseSort(context, playlistsBloc),
                isGridView: state.isGridView,
                onViewToggleTap: () =>
                    playlistsBloc.add(const PlaylistsEvent.toggleViewMode()),
                onNewPlaylistTap: () =>
                    _handleNewPlaylist(context, playlistsBloc),
              ),
              SizedBox(height: 20.h),

              // Smart Crates Section (✨ Smart Crates | ON-DEVICE)
              SmartCratesSection(
                isGridView: state.isGridView,
                libraryRevision: context.select(
                  (HomeBloc bloc) => bloc.state.videoLibraryRevision,
                ),
                onCrateTap: (crateId) {
                  if (crateId == 'favorites') {
                    context.push(AppRoutes.favorites);
                  } else if (crateId == 'most_played') {
                    context.push(AppRoutes.mostPlayed);
                  } else if (crateId == 'recently_added') {
                    context.push(AppRoutes.recentlyAdded);
                  } else if (crateId == 'hi_res') {
                    context.push(AppRoutes.hiRes);
                  }
                },
              ),
              SizedBox(height: 24.h),

              // User Custom Playlists Section or Animated Empty State
              if (state.status == PlaylistsStatus.error)
                TextButton.icon(
                  onPressed: () =>
                      playlistsBloc.add(const LoadPlaylistsEvent()),
                  icon: const Icon(Icons.refresh_rounded),
                  label: Text(l10n.retry),
                ),
              if (state.customPlaylists.isNotEmpty)
                CustomPlaylistsSection(
                  playlists: playlists,
                  isGridView: state.isGridView,
                )
              else if (state.status == PlaylistsStatus.success)
                FadeSlideIn(
                  delay: const Duration(milliseconds: 100),
                  child: _buildEmptyCustomPlaylistsCard(context, appColors),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEmptyCustomPlaylistsCard(
    BuildContext context,
    AppThemeColors appColors,
  ) {
    final l10n = context.currentLocalizations;
    final text = Theme.of(context).textTheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: appColors.outline.withValues(alpha: 0.14)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(Icons.playlist_add_outlined, color: appColors.primaryGold),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.noCustomPlaylistsYet, style: text.titleSmall),
                  const SizedBox(height: 4),
                  Text(l10n.playlistsEmptyHint, style: text.bodySmall),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
