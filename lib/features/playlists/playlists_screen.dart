import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_bloc.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_event.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_state.dart';
import 'package:maxler_player/features/playlists/widgets/widgets.dart';

class PlaylistsScreen extends StatelessWidget {
  const PlaylistsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlaylistsBloc, PlaylistsState>(
      builder: (context, state) {
        final playlistsBloc = context.read<PlaylistsBloc>();

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Header Control Bar (Date Modified, Grid Toggle, + New Playlist)
              PlaylistsHeaderActions(
                currentSortType: state.currentSortType,
                isGridView: state.isGridView,
                onSortTap: () {
                  // Handle sort tap
                },
                onViewToggleTap: () {
                  playlistsBloc.add(const PlaylistsEvent.toggleViewMode());
                },
                onNewPlaylistTap: () {
                  playlistsBloc.add(
                    const PlaylistsEvent.createPlaylist(
                      name: 'New Custom Set',
                    ),
                  );
                },
              ),
              SizedBox(height: 20.h),

              // 2. Smart Crates Section (✨ Smart Crates | ON-DEVICE)
              SmartCratesSection(
                onCrateTap: (crateId) {
                  // Handle smart crate selection
                },
              ),
              SizedBox(height: 20.h),

              // 3. Collection Filter Category Chips Row
              PlaylistsFilterChips(
                selectedIndex: state.selectedFilterIndex,
                onFilterSelected: (index) {
                  playlistsBloc.add(
                    PlaylistsEvent.filterPlaylists(filterIndex: index),
                  );
                },
              ),
              SizedBox(height: 20.h),

              // 4. Custom Playlists Header Row & Cards List
              CustomPlaylistsSection(
                playlists: state.customPlaylists,
                onBatchEditTap: () {
                  playlistsBloc.add(const PlaylistsEvent.batchEdit());
                },
                onPlaylistPlayTap: (playlist) {
                  playlistsBloc.add(
                    PlaylistsEvent.playPlaylist(
                      playlistTitle: playlist.title,
                    ),
                  );
                },
                onPlaylistOptionsTap: (playlist) {
                  // Handle options
                },
              ),
              SizedBox(height: 16.h),

              // 5. Local Metadata Backup Card
              PlaylistsBackupCard(
                onBackupTap: () {
                  playlistsBloc.add(const PlaylistsEvent.backupMetadata());
                },
              ),
              SizedBox(height: 24.h),
            ],
          ),
        );
      },
    );
  }
}
