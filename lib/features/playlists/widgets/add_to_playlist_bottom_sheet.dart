import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/database/api/database_repository.dart';
import 'package:maxler_player/core/database/app_database.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/playlists/widgets/create_playlist_bottom_sheet.dart';

class AddToPlaylistBottomSheet extends StatefulWidget {
  final LocalAudioTrack track;

  const AddToPlaylistBottomSheet({super.key, required this.track});

  static Future<void> show({
    required BuildContext context,
    required LocalAudioTrack track,
  }) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => AddToPlaylistBottomSheet(track: track),
    );
  }

  @override
  State<AddToPlaylistBottomSheet> createState() => _AddToPlaylistBottomSheetState();
}

class _AddToPlaylistBottomSheetState extends State<AddToPlaylistBottomSheet> {
  late final DatabaseRepository _dbRepo;
  List<Playlist> _playlists = [];
  Map<int, int> _playlistTrackCounts = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _dbRepo = serviceLocator<DatabaseRepository>();
    _loadPlaylists();
  }

  Future<void> _loadPlaylists() async {
    setState(() => _isLoading = true);
    try {
      final playlists = await _dbRepo.getAllPlaylists();
      final counts = <int, int>{};
      for (final p in playlists) {
        final songs = await _dbRepo.getSongsForPlaylist(p.id);
        counts[p.id] = songs.length;
      }
      if (mounted) {
        setState(() {
          _playlists = playlists;
          _playlistTrackCounts = counts;
          _isLoading = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _handleCreateAndAdd() async {
    final result = await CreatePlaylistBottomSheet.show(context: context);
    if (result != null && mounted) {
      try {
        final newId = await _dbRepo.createPlaylist(
          name: result.name,
          formatTag: 'PLAYLIST',
        );

        // Add all tracks selected in the Create Playlist dialog
        for (final track in result.selectedTracks) {
          await _dbRepo.addSongToPlaylist(
            playlistId: newId,
            songId: track.id.toString(),
            title: track.title,
            artist: track.artist,
            duration: track.durationFormatted,
            path: track.path,
          );
        }

        // Also add the triggering track if not already included in selectedTracks
        final isAlreadyAdded = result.selectedTracks.any(
          (t) => t.id.toString() == widget.track.id.toString() || t.path == widget.track.path,
        );
        if (!isAlreadyAdded) {
          await _dbRepo.addSongToPlaylist(
            playlistId: newId,
            songId: widget.track.id.toString(),
            title: widget.track.title,
            artist: widget.track.artist,
            duration: widget.track.durationFormatted,
            path: widget.track.path,
          );
        }

        if (mounted) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                context.currentLocalizations.createdPlaylistAndAddedTracks(result.name),
              ),
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(context.currentLocalizations.failedToCreatePlaylist(e.toString())),
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      }
    }
  }

  Future<void> _addTrackToPlaylist(Playlist playlist) async {
    try {
      await _dbRepo.addSongToPlaylist(
        playlistId: playlist.id,
        songId: widget.track.id.toString(),
        title: widget.track.title,
        artist: widget.track.artist,
        duration: widget.track.durationFormatted,
        path: widget.track.path,
      );
      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              context.currentLocalizations.addedTrackToPlaylistMsg(
                widget.track.title,
                playlist.name,
              ),
            ),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.currentLocalizations.failedToAddToPlaylist(e.toString())),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Container(
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
        border: Border.all(
          color: appColors.primaryGold.withValues(alpha: 0.3),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: appColors.primaryGold.withValues(alpha: 0.15),
            blurRadius: 28,
            offset: const Offset(0, -6),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 20.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Drag Handle Bar
              Center(
                child: Container(
                  width: 38.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: appColors.outline.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              SizedBox(height: 16.h),

              // Title Row (+ New Playlist Action)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(8.r),
                        decoration: BoxDecoration(
                          color: appColors.primaryGold.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: appColors.primaryGold.withValues(alpha: 0.4),
                            width: 1,
                          ),
                        ),
                        child: Icon(
                          Icons.playlist_add_rounded,
                          color: appColors.primaryGold,
                          size: 22.sp,
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Text(
                        context.currentLocalizations.addToPlaylist,
                        style: TextStyle(
                          color: appColors.textPrimary,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  ElevatedButton.icon(
                    onPressed: _handleCreateAndAdd,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: appColors.primaryGold,
                      foregroundColor: Colors.black,
                      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      elevation: 0,
                    ),
                    icon: Icon(Icons.add_rounded, color: Colors.black, size: 18.sp),
                    label: Text(
                      context.currentLocalizations.newPlaylist,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 14.h),

              // Audio Track Preview Card
              Container(
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  color: appColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: appColors.primaryGold.withValues(alpha: 0.25),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44.r,
                      height: 44.r,
                      decoration: BoxDecoration(
                        color: appColors.primaryGold.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.music_note_rounded,
                          color: appColors.primaryGold,
                          size: 24.sp,
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.track.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: appColors.textPrimary,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            '${widget.track.artist} • ${widget.track.durationFormatted}',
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
                  ],
                ),
              ),
              SizedBox(height: 16.h),

              // Section Label: Select Target Playlist
              Text(
                isRtl ? 'اختر قائمة التشغيل:' : 'Select Target Playlist:',
                style: TextStyle(
                  color: appColors.textSecondary,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 10.h),

              // Playlist Options List
              if (_isLoading)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 28.h),
                  child: Center(
                    child: CircularProgressIndicator(color: appColors.primaryGold),
                  ),
                )
              else if (_playlists.isEmpty)
                Container(
                  padding: EdgeInsets.all(20.r),
                  decoration: BoxDecoration(
                    color: appColors.surfaceContainer,
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(
                      color: appColors.outline.withValues(alpha: 0.15),
                    ),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        Icons.queue_music_rounded,
                        color: appColors.textSecondary.withValues(alpha: 0.5),
                        size: 40.sp,
                      ),
                      SizedBox(height: 10.h),
                      Text(
                        isRtl ? 'لا توجد قوائم تشغيل مخصصة حالياً' : 'No Custom Playlists Created Yet',
                        style: TextStyle(
                          color: appColors.textPrimary,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        isRtl
                            ? 'انقر على "قائمة جديدة" لإنشاء قائمة وإضافة هذا المقطع إليها.'
                            : 'Tap "+ New Playlist" to create a playlist and add this song directly.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: appColors.textSecondary,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                )
              else
                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    physics: const BouncingScrollPhysics(),
                    itemCount: _playlists.length,
                    separatorBuilder: (context, index) => SizedBox(height: 10.h),
                    itemBuilder: (context, index) {
                      final playlist = _playlists[index];
                      final trackCount = _playlistTrackCounts[playlist.id] ?? 0;

                      return Container(
                        decoration: BoxDecoration(
                          color: appColors.surfaceContainer,
                          borderRadius: BorderRadius.circular(16.r),
                          border: Border.all(
                            color: appColors.outline.withValues(alpha: 0.15),
                            width: 1,
                          ),
                        ),
                        child: Material(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(16.r),
                          child: InkWell(
                            onTap: () => _addTrackToPlaylist(playlist),
                            borderRadius: BorderRadius.circular(16.r),
                            child: Padding(
                              padding: EdgeInsets.all(12.r),
                              child: Row(
                                children: [
                                  Container(
                                    width: 44.r,
                                    height: 44.r,
                                    decoration: BoxDecoration(
                                      color: appColors.primaryGold.withValues(alpha: 0.15),
                                      borderRadius: BorderRadius.circular(12.r),
                                      border: Border.all(
                                        color: appColors.primaryGold.withValues(alpha: 0.3),
                                        width: 1,
                                      ),
                                    ),
                                    child: Center(
                                      child: Icon(
                                        Icons.queue_music_rounded,
                                        color: appColors.primaryGold,
                                        size: 22.sp,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 12.w),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          playlist.name,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            color: appColors.textPrimary,
                                            fontSize: 15.sp,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                        SizedBox(height: 2.h),
                                        Text(
                                          trackCount == 1
                                              ? (isRtl ? 'مقطع واحد' : '1 track')
                                              : (isRtl ? '$trackCount مقاطع' : '$trackCount tracks'),
                                          style: TextStyle(
                                            color: appColors.primaryGold,
                                            fontSize: 11.5.sp,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                                    decoration: BoxDecoration(
                                      color: appColors.primaryGold.withValues(alpha: 0.15),
                                      borderRadius: BorderRadius.circular(10.r),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.add_rounded,
                                          color: appColors.primaryGold,
                                          size: 16.sp,
                                        ),
                                        SizedBox(width: 4.w),
                                        Text(
                                          isRtl ? 'إضافة' : 'Add',
                                          style: TextStyle(
                                            color: appColors.primaryGold,
                                            fontSize: 11.5.sp,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
