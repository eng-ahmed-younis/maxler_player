import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/database/api/database_repository.dart';
import 'package:maxler_player/core/database/app_database.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/playlists/widgets/create_playlist_bottom_sheet.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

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
      var playlists = await _dbRepo.getAllPlaylists();
      if (playlists.isEmpty) {
        // Seed default playlists if database is empty
        await _dbRepo.createPlaylist(name: 'Late Night Chill', formatTag: 'FLAC');
        await _dbRepo.createPlaylist(name: 'Roadtrip Heavy Bass', formatTag: '24-BIT');
        await _dbRepo.createPlaylist(name: 'Acoustic & Classical Sessions', formatTag: 'DSD');
        await _dbRepo.createPlaylist(name: 'Offline Video Mixtape', formatTag: '4K HDR');
        playlists = await _dbRepo.getAllPlaylists();
      }
      if (mounted) {
        setState(() {
          _playlists = playlists;
          _isLoading = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() => _isLoading = false);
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
        final isRtl = Directionality.of(context) == TextDirection.rtl;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isRtl
                  ? 'تمت إضافة "${widget.track.title}" إلى ${playlist.name}'
                  : 'Added "${widget.track.title}" to ${playlist.name}',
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
            content: Text('Failed to add to playlist: $e'),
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
          color: appColors.primaryGold.withValues(alpha: 0.25),
          width: 1,
        ),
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
                    color: appColors.outline.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              SizedBox(height: 16.h),

              // Title Row (+ New Playlist Button)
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
                        ),
                        child: Icon(
                          Icons.playlist_add_rounded,
                          color: appColors.primaryGold,
                          size: 20.sp,
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Text(
                        context.l10n.addToPlaylist,
                        style: TextStyle(
                          color: appColors.textPrimary,
                          fontSize: 18.sp,
                          fontWeight: AppFontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  TextButton.icon(
                    onPressed: () async {
                      final result = await CreatePlaylistBottomSheet.show(context: context);
                      if (result != null && mounted) {
                        await _dbRepo.createPlaylist(
                          name: result.name,
                          formatTag: result.formatTag,
                        );
                        _loadPlaylists();
                      }
                    },
                    icon: Icon(Icons.add_rounded, color: appColors.primaryGold, size: 18.sp),
                    label: Text(
                      context.l10n.newPlaylist,
                      style: TextStyle(
                        color: appColors.primaryGold,
                        fontSize: 12.sp,
                        fontWeight: AppFontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),

              // Playlist Options List
              if (_isLoading)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 32.h),
                  child: Center(
                    child: CircularProgressIndicator(color: appColors.primaryGold),
                  ),
                )
              else if (_playlists.isEmpty)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 24.h),
                  child: Center(
                    child: Text(
                      isRtl ? 'لا توجد قوائم تشغيل مخصصة' : 'No custom playlists available',
                      style: TextStyle(
                        color: appColors.textSecondary,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                )
              else
                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    physics: const BouncingScrollPhysics(),
                    itemCount: _playlists.length,
                    separatorBuilder: (context, index) => SizedBox(height: 8.h),
                    itemBuilder: (context, index) {
                      final playlist = _playlists[index];
                      return Container(
                        decoration: BoxDecoration(
                          color: appColors.surfaceContainer,
                          borderRadius: BorderRadius.circular(14.r),
                          border: Border.all(
                            color: appColors.outline.withValues(alpha: 0.1),
                          ),
                        ),
                        child: Material(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(14.r),
                          child: InkWell(
                            onTap: () => _addTrackToPlaylist(playlist),
                            borderRadius: BorderRadius.circular(14.r),
                            child: Padding(
                              padding: EdgeInsets.all(12.r),
                              child: Row(
                                children: [
                                  Container(
                                    width: 42.r,
                                    height: 42.r,
                                    decoration: BoxDecoration(
                                      color: appColors.primaryGold.withValues(alpha: 0.15),
                                      borderRadius: BorderRadius.circular(10.r),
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
                                            fontSize: 14.sp,
                                            fontWeight: AppFontWeight.bold,
                                          ),
                                        ),
                                        SizedBox(height: 2.h),
                                        Text(
                                          playlist.formatTag,
                                          style: TextStyle(
                                            color: appColors.primaryGold,
                                            fontSize: 10.sp,
                                            fontWeight: AppFontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Icon(
                                    Icons.add_circle_outline_rounded,
                                    color: appColors.primaryGold,
                                    size: 22.sp,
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
