import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/helpers/helpers.dart';
import 'package:maxler_player/core/database/api/database_repository.dart';
import 'package:maxler_player/core/database/app_database.dart';
import 'package:maxler_player/core/theme/system/app_system_bar_style.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/features/main/widgets/main_mini_player.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_state.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class PlaylistDetailScreen extends StatefulWidget {
  final CustomPlaylistItemData playlist;

  const PlaylistDetailScreen({
    super.key,
    required this.playlist,
  });

  @override
  State<PlaylistDetailScreen> createState() => _PlaylistDetailScreenState();
}

class _PlaylistDetailScreenState extends State<PlaylistDetailScreen> {
  late final DatabaseRepository _dbRepo;
  List<PlaylistSong> _playlistSongs = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _dbRepo = serviceLocator<DatabaseRepository>();
    _loadPlaylistSongs();
  }

  Future<void> _loadPlaylistSongs() async {
    final id = widget.playlist.id;
    if (id == null) {
      setState(() => _isLoading = false);
      return;
    }

    setState(() => _isLoading = true);
    try {
      final songs = await _dbRepo.getSongsForPlaylist(id);
      if (mounted) {
        setState(() {
          _playlistSongs = songs;
          _isLoading = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _removeSong(PlaylistSong song) async {
    final id = widget.playlist.id;
    if (id == null) return;

    try {
      await _dbRepo.removeSongFromPlaylist(playlistId: id, songId: song.songId);
      _loadPlaylistSongs();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Removed "${song.title}" from playlist'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (_) {}
  }

  void _playSong(PlaylistSong song) {
    final audioTrack = LocalAudioTrack(
      id: int.tryParse(song.songId) ?? 0,
      title: song.title,
      artist: song.artist ?? 'Unknown Artist',
      album: widget.playlist.title,
      durationMs: 240000,
      path: song.path ?? '',
      fileSize: 1024 * 1024 * 5,
      fileFormat: widget.playlist.formatTag.toLowerCase(),
      bitrate: 320000,
      sampleRate: 44100,
    );
    context.read<HomeBloc>().add(HomeEvent.playTrack(track: audioTrack));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Playing "${song.title}"'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _playAll() {
    if (_playlistSongs.isNotEmpty) {
      _playSong(_playlistSongs.first);
    }
  }

  void _showAddSongsModal() {
    final homeState = context.read<HomeBloc>().state;
    final availableTracks = homeState.audioTracks;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final appColors = context.appColors;

    showModalBottomSheet(
      context: context,
      backgroundColor: appColors.surfaceContainerLow,
      isScrollControlled: true,
      useSafeArea: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (modalContext) {
        return Container(
          padding: EdgeInsets.all(16.r),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 36.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: appColors.outline.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              verticalSpacing(16),
              Text(
                isRtl ? 'إضافة مقاطع للقائمة' : 'Add Tracks to Playlist',
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: AppFontWeight.bold,
                ),
              ),
              SizedBox(height: 12.h),
              if (availableTracks.isEmpty)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 24.h),
                  child: Center(
                    child: Text(
                      isRtl ? 'لا توجد مقاطع صوتية متوفرة' : 'No audio tracks found on device',
                      style: TextStyle(color: appColors.textSecondary),
                    ),
                  ),
                )
              else
                SizedBox(
                  height: 0.5.sh,
                  child: ListView.separated(
                    itemCount: availableTracks.length,
                    separatorBuilder: (context, index) => verticalSpacing(8),
                    itemBuilder: (context, index) {
                      final track = availableTracks[index];
                      return ListTile(
                        leading: Icon(Icons.music_note_rounded, color: appColors.primaryGold),
                        title: Text(
                          track.title,
                          style: TextStyle(color: appColors.textPrimary, fontSize: 14.sp),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Text(
                          track.artist,
                          style: TextStyle(color: appColors.textSecondary, fontSize: 12.sp),
                        ),
                        trailing: IconButton(
                          icon: Icon(Icons.add_circle_outline_rounded, color: appColors.primaryGold),
                          onPressed: () async {
                            final id = widget.playlist.id;
                            if (id != null) {
                              await _dbRepo.addSongToPlaylist(
                                playlistId: id,
                                songId: track.id.toString(),
                                title: track.title,
                                artist: track.artist,
                                duration: track.durationFormatted,
                                path: track.path,
                              );
                              _loadPlaylistSongs();
                              if (context.mounted) {
                                Navigator.pop(modalContext);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Added "${track.title}"'),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              }
                            }
                          },
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppSystemBarStyle.styleFor(context),
      child: Scaffold(
      backgroundColor: appColors.surface,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            isRtl ? Icons.arrow_forward_rounded : Icons.arrow_back_rounded,
            color: appColors.textPrimary,
          ),
          onPressed: () => context.pop(),
        ),
        title: Text(
          widget.playlist.title,
          style: TextStyle(
            color: appColors.textPrimary,
            fontSize: 18.sp,
            fontWeight: AppFontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent),
            onPressed: () {
              final id = widget.playlist.id;
              if (id != null) {
                showDialog(
                  context: context,
                  builder: (dialogContext) {
                    return AlertDialog(
                      backgroundColor: appColors.surfaceContainerLow,
                      title: Text('Delete Playlist', style: TextStyle(color: appColors.textPrimary)),
                      content: Text(
                        'Are you sure you want to delete "${widget.playlist.title}"?',
                        style: TextStyle(color: appColors.textSecondary),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(dialogContext),
                          child: Text('Cancel', style: TextStyle(color: appColors.textSecondary)),
                        ),
                        TextButton(
                          onPressed: () async {
                            Navigator.pop(dialogContext);
                            await _dbRepo.deletePlaylist(id);
                            if (context.mounted) {
                              context.pop();
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Deleted playlist "${widget.playlist.title}"')),
                              );
                            }
                          },
                          child: const Text('Delete', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    );
                  },
                );
              }
            },
          ),
        ],
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator(color: appColors.primaryGold))
          : SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.all(16.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Playlist Cover Header
                  Container(
                    width: 110.r,
                    height: 110.r,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20.r),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: widget.playlist.thumbnailGradient,
                      ),
                      border: Border.all(
                        color: appColors.primaryGold.withValues(alpha: 0.4),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: appColors.primaryGold.withValues(alpha: 0.2),
                          blurRadius: 16,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Icon(
                        widget.playlist.thumbnailIcon,
                        color: appColors.primaryGold,
                        size: 48.sp,
                      ),
                    ),
                  ),
                  SizedBox(height: 14.h),

                  // Title & Info
                  Text(
                    widget.playlist.title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: appColors.textPrimary,
                      fontSize: 22.sp,
                      fontWeight: AppFontWeight.extraBold,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    '${_playlistSongs.length} ${isRtl ? 'مقاطع' : 'tracks'} • ${widget.playlist.formatTag}',
                    style: TextStyle(
                      color: appColors.primaryGold,
                      fontSize: 13.sp,
                      fontWeight: AppFontWeight.semiBold,
                    ),
                  ),
                  verticalSpacing(16),

                  // Play All & Add Tracks Action Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        onPressed: _playlistSongs.isNotEmpty ? _playAll : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: appColors.primaryGold,
                          foregroundColor: Colors.black,
                          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14.r),
                          ),
                        ),
                        icon: const Icon(Icons.play_arrow_rounded, color: Colors.black),
                        label: Text(
                          isRtl ? 'تشغيل الكل' : 'Play All',
                          style: TextStyle(fontSize: 14.sp, fontWeight: AppFontWeight.bold),
                        ),
                      ),
                      horizontalSpacing(12),
                      OutlinedButton.icon(
                        onPressed: _showAddSongsModal,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: appColors.primaryGold,
                          side: BorderSide(color: appColors.primaryGold),
                          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14.r),
                          ),
                        ),
                        icon: const Icon(Icons.add_rounded),
                        label: Text(
                          isRtl ? 'إضافة مقطع' : 'Add Tracks',
                          style: TextStyle(fontSize: 14.sp, fontWeight: AppFontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),

                  // Tracks List Header
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      isRtl ? 'مقاطع القائمة (${_playlistSongs.length})' : 'PLAYLIST TRACKS (${_playlistSongs.length})',
                      style: TextStyle(
                        color: appColors.textSecondary,
                        fontSize: 12.sp,
                        fontWeight: AppFontWeight.extraBold,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ),
                  SizedBox(height: 12.h),

                  // Custom Playlist Tracks List
                  if (_playlistSongs.isEmpty)
                    Container(
                      padding: EdgeInsets.all(24.r),
                      decoration: BoxDecoration(
                        color: appColors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(color: appColors.outline.withValues(alpha: 0.1)),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.queue_music_rounded,
                            size: 48.sp,
                            color: appColors.textSecondary.withValues(alpha: 0.4),
                          ),
                          SizedBox(height: 12.h),
                          Text(
                            isRtl ? 'لا توجد مقاطع في هذه القائمة بعد' : 'No custom tracks added to this playlist yet',
                            style: TextStyle(
                              color: appColors.textSecondary,
                              fontSize: 14.sp,
                              fontWeight: AppFontWeight.semiBold,
                            ),
                          ),
                          verticalSpacing(8),
                          Text(
                            isRtl ? 'انقر على "إضافة مقطع" لإضافة أغاني لهذه القائمة' : 'Tap "+ Add Tracks" above to add songs to this custom playlist.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: appColors.textSecondary.withValues(alpha: 0.7),
                              fontSize: 12.sp,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _playlistSongs.length,
                      separatorBuilder: (context, index) => verticalSpacing(8),
                      itemBuilder: (context, index) {
                        final song = _playlistSongs[index];
                        return Container(
                          decoration: BoxDecoration(
                            color: appColors.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(14.r),
                            border: Border.all(
                              color: appColors.outline.withValues(alpha: 0.1),
                            ),
                          ),
                          child: Material(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(14.r),
                            child: InkWell(
                              onTap: () => _playSong(song),
                              borderRadius: BorderRadius.circular(14.r),
                              child: Padding(
                                padding: EdgeInsets.all(12.r),
                                child: Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(10.r),
                                      decoration: BoxDecoration(
                                        color: appColors.primaryGold.withValues(alpha: 0.15),
                                        borderRadius: BorderRadius.circular(10.r),
                                      ),
                                      child: Icon(
                                        Icons.music_note_rounded,
                                        color: appColors.primaryGold,
                                        size: 20.sp,
                                      ),
                                    ),
                                    horizontalSpacing(12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            song.title,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              color: appColors.textPrimary,
                                              fontSize: 14.sp,
                                              fontWeight: AppFontWeight.bold,
                                            ),
                                          ),
                                          verticalSpacing(2),
                                          Text(
                                            '${song.artist ?? "Unknown Artist"} • ${song.duration ?? "0:00"}',
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              color: appColors.textSecondary,
                                              fontSize: 12.sp,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    IconButton(
                                      icon: Icon(
                                        Icons.remove_circle_outline_rounded,
                                        color: Colors.redAccent.withValues(alpha: 0.7),
                                        size: 20.sp,
                                      ),
                                      onPressed: () => _removeSong(song),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                ],
              ),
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
