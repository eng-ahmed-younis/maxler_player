import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/widgets/fade_slide_in.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_bloc.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_event.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_state.dart';
import 'package:maxler_player/features/playlists/widgets/widgets.dart';

class PlaylistsScreen extends StatelessWidget {
  const PlaylistsScreen({super.key});

  Future<void> _handleNewPlaylist(BuildContext context, PlaylistsBloc bloc) async {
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

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return BlocBuilder<PlaylistsBloc, PlaylistsState>(
      builder: (context, state) {
        final playlistsBloc = context.read<PlaylistsBloc>();

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Actions Row (Sort | View | + New Playlist)
              PlaylistsHeaderActions(
                currentSortType: 'Date Modified',
                isGridView: false,
                onNewPlaylistTap: () => _handleNewPlaylist(context, playlistsBloc),
              ),
              SizedBox(height: 20.h),

              // Smart Crates Section (✨ Smart Crates | ON-DEVICE)
              SmartCratesSection(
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
              if (state.customPlaylists.isNotEmpty) ...[
                CustomPlaylistsSection(
                  playlists: state.customPlaylists,
                ),
                SizedBox(height: 24.h),
              ] else ...[
                FadeSlideIn(
                  delay: const Duration(milliseconds: 100),
                  child: _buildEmptyCustomPlaylistsCard(context, appColors, playlistsBloc),
                ),
                SizedBox(height: 24.h),
              ],

              // Local Metadata Backup Card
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

  Widget _buildEmptyCustomPlaylistsCard(
    BuildContext context,
    AppThemeColors appColors,
    PlaylistsBloc playlistsBloc,
  ) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(22.r),
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(22.r),
        border: Border.all(
          color: appColors.primaryGold.withValues(alpha: 0.25),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: appColors.primaryGold.withValues(alpha: 0.05),
            blurRadius: 16,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 64.r,
            height: 64.r,
            decoration: BoxDecoration(
              color: appColors.surfaceContainer,
              shape: BoxShape.circle,
              border: Border.all(
                color: appColors.primaryGold.withValues(alpha: 0.4),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: appColors.primaryGold.withValues(alpha: 0.2),
                  blurRadius: 12,
                ),
              ],
            ),
            child: Icon(
              Icons.queue_music_rounded,
              color: appColors.primaryGold,
              size: 32.sp,
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            'No Custom Playlists Yet',
            style: TextStyle(
              color: appColors.textPrimary,
              fontSize: 17.sp,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            'Craft your personalized acoustic sets and organize your offline music library.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: appColors.textSecondary,
              fontSize: 12.5.sp,
              height: 1.4,
            ),
          ),
          SizedBox(height: 18.h),
          ElevatedButton.icon(
            onPressed: () => _handleNewPlaylist(context, playlistsBloc),
            style: ElevatedButton.styleFrom(
              backgroundColor: appColors.primaryGold,
              foregroundColor: Colors.black,
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14.r),
              ),
              elevation: 4,
              shadowColor: appColors.primaryGold.withValues(alpha: 0.35),
            ),
            icon: Icon(Icons.add_rounded, size: 20.sp),
            label: Text(
              'Create Your First Playlist',
              style: TextStyle(
                fontSize: 13.5.sp,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
