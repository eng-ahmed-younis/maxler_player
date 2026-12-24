import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/theme/system/app_system_bar_style.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/widgets/app_back_button.dart';
import 'package:maxler_player/core/widgets/fade_slide_in.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/features/main/widgets/main_mini_player.dart';
import 'package:maxler_player/features/playlist_details/bloc/playlist_details_bloc.dart';
import 'package:maxler_player/features/playlist_details/bloc/playlist_details_event.dart';
import 'package:maxler_player/features/playlist_details/bloc/playlist_details_state.dart';
import 'package:maxler_player/features/playlist_details/utils/playlist_song_extension.dart';
import 'package:maxler_player/features/playlist_details/widgets/widgets.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_state.dart';
import 'package:maxler_player/features/playlists/utils/export_playlist.dart';

class PlaylistDetailsScreen extends StatelessWidget {
  final CustomPlaylistItemData playlist;

  const PlaylistDetailsScreen({
    super.key,
    required this.playlist,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => serviceLocator<PlaylistDetailsBloc>()
        ..add(
          LoadPlaylistDetailsEvent(
            playlistId: playlist.id,
            title: playlist.title,
          ),
        ),
      child: PlaylistDetailsView(playlist: playlist),
    );
  }
}

class PlaylistDetailsView extends StatelessWidget {
  final CustomPlaylistItemData playlist;

  const PlaylistDetailsView({
    super.key,
    required this.playlist,
  });

  void _showAddSongsModal(
    BuildContext context,
    PlaylistDetailsState detailState,
  ) {
    final availableTracks = context.read<HomeBloc>().state.audioTracks;
    final existingSongIds = detailState.songs.map((s) => s.songId).toSet();
    final detailBloc = context.read<PlaylistDetailsBloc>();

    PlaylistAddSongsModal.show(
      context: context,
      playlist: playlist,
      availableTracks: availableTracks,
      existingSongIds: existingSongIds,
      onAddTrack: (track) {
        detailBloc.add(AddSongToPlaylistDetailsEvent(track: track));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.currentLocalizations;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppSystemBarStyle.styleFor(context),
      child: Scaffold(
        backgroundColor: appColors.surface,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: const AppBackButton(),
          title: Text(
            playlist.title,
            style: TextStyle(
              color: appColors.textPrimary,
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          actions: [
            BlocBuilder<PlaylistDetailsBloc, PlaylistDetailsState>(
              builder: (context, state) => IconButton(
                tooltip: l10n.exportPlaylistFile,
                icon: const Icon(Icons.ios_share_rounded),
                onPressed: state.playlistId == null || state.songs.isEmpty
                    ? null
                    : () => exportPlaylist(context, id: state.playlistId!, title: playlist.title, songs: state.songs),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline_rounded,
                  color: Colors.redAccent),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (dialogContext) {
                    return AlertDialog(
                      backgroundColor: appColors.surfaceContainerLow,
                      title: Text(l10n.deletePlaylist,
                          style: TextStyle(color: appColors.textPrimary)),
                      content: Text(
                        l10n.deletePlaylistConfirm(playlist.title),
                        style: TextStyle(color: appColors.textSecondary),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(dialogContext),
                          child: Text(l10n.cancel,
                              style: TextStyle(color: appColors.textSecondary)),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(dialogContext);
                            context
                                .read<PlaylistDetailsBloc>()
                                .add(const DeletePlaylistDetailsEvent());
                            context.pop();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(l10n.deletedPlaylistMsg(playlist.title)),
                              ),
                            );
                          },
                          child: Text(l10n.delete,
                              style: const TextStyle(
                                  color: Colors.redAccent,
                                  fontWeight: FontWeight.bold)),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ],
        ),
        body: BlocConsumer<PlaylistDetailsBloc, PlaylistDetailsState>(
          listenWhen: (previous, current) => previous.coverSaveFailures != current.coverSaveFailures,
          listener: (context, state) => ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.playlistCoverSaveFailed)),
          ),
          builder: (context, state) {
            if (state.status == PlaylistDetailsStatus.loading) {
              return Center(
                child: CircularProgressIndicator(color: appColors.primaryGold),
              );
            }

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.all(16.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Playlist Cover Header Widget with Animation
                  FadeSlideIn(
                    delay: const Duration(milliseconds: 200),
                    child: PlaylistDetailsHeader(
                      playlist: playlist,
                      songCount: state.songs.length,
                      customImagePath: state.customImagePath,
                      onImagePicked: (path) {
                        context.read<PlaylistDetailsBloc>().add(UpdatePlaylistImageEvent(imagePath: path));
                      },
                      onPlayAllTap: () {
                        if (state.songs.isNotEmpty) {
                          state.songs.first.play(context, playlist.title, state.songs);
                        }
                      },
                      onAddTracksTap: () => _showAddSongsModal(context, state),
                    ),
                  ),
                  SizedBox(height: 24.h),

                  // Playlist Tracks Section Header
                  FadeSlideIn(
                    delay: const Duration(milliseconds: 300),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        l10n.playlistTracksHeader(state.songs.length.toString()),
                        style: TextStyle(
                          color: appColors.textSecondary,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 12.h),

                  // Tracks List Widget with Staggered Animation
                  FadeSlideIn(
                    delay: const Duration(milliseconds: 150),
                    child: PlaylistDetailsTracksList(
                      songs: state.songs,
                      onSongTap: (song) => song.play(context, playlist.title, state.songs),
                      onRemoveSongTap: (song) {
                        context
                            .read<PlaylistDetailsBloc>()
                            .add(RemoveSongFromPlaylistDetailsEvent(song: song));
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        bottomNavigationBar: BlocBuilder<HomeBloc, HomeState>(
          buildWhen: (previous, current) =>
              previous.activePlayingTrack != current.activePlayingTrack ||
              previous.isAudioPlaying != current.isAudioPlaying,
          builder: (context, homeState) {
            final activeTrack = homeState.activePlayingTrack;
            if (activeTrack == null) return const SizedBox.shrink();

            return MainMiniPlayer(
              hasActiveTrack: true,
              isPlaying: homeState.isAudioPlaying,
              activeTrack: activeTrack,
              title: activeTrack.title,
              artist: activeTrack.artist,
              format: activeTrack.fileFormat.toUpperCase(),
              audioSpec: activeTrack.formattedAudioSpec,
              onTap: () {
                context.push(AppRoutes.player);
              },
              onPlayPausePressed: () {
                context.read<HomeBloc>().add(const HomeEvent.togglePlayPause());
              },
            );
          },
        ),
      ),
    );
  }
}
