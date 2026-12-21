import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_state.dart';

class PlaylistAddSongsModal extends StatefulWidget {
  final CustomPlaylistItemData playlist;
  final List<LocalAudioTrack> availableTracks;
  final Set<String> existingSongIds;
  final ValueChanged<LocalAudioTrack> onAddTrack;

  const PlaylistAddSongsModal({
    super.key,
    required this.playlist,
    required this.availableTracks,
    required this.existingSongIds,
    required this.onAddTrack,
  });

  static void show({
    required BuildContext context,
    required CustomPlaylistItemData playlist,
    required List<LocalAudioTrack> availableTracks,
    required Set<String> existingSongIds,
    required ValueChanged<LocalAudioTrack> onAddTrack,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (modalContext) => PlaylistAddSongsModal(
        playlist: playlist,
        availableTracks: availableTracks,
        existingSongIds: existingSongIds,
        onAddTrack: onAddTrack,
      ),
    );
  }

  @override
  State<PlaylistAddSongsModal> createState() => _PlaylistAddSongsModalState();
}

class _PlaylistAddSongsModalState extends State<PlaylistAddSongsModal> {
  String _searchQuery = '';
  final Set<String> _newlyAddedSongIds = {};

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    final filteredTracks = _searchQuery.isEmpty
        ? widget.availableTracks
        : widget.availableTracks.where((t) {
            final query = _searchQuery.toLowerCase();
            return t.title.toLowerCase().contains(query) ||
                t.artist.toLowerCase().contains(query);
          }).toList();

    final gradientColors = (widget.playlist.thumbnailGradient.length >= 2)
        ? widget.playlist.thumbnailGradient
        : const [Color(0xFF2C2214), Color(0xFF14100B)];

    return Container(
      height: 0.8.sh,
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
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Smooth Drag Handle Bar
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

              // Header Row with Target Playlist Name & Cover Badge
              Row(
                children: [
                  Container(
                    width: 46.r,
                    height: 46.r,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14.r),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: gradientColors,
                      ),
                      border: Border.all(
                        color: appColors.primaryGold.withValues(alpha: 0.4),
                        width: 1.2,
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        widget.playlist.thumbnailIcon,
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
                          isRtl ? 'إضافة مقاطع صوتية للقائمة' : 'Add Tracks to Playlist',
                          style: TextStyle(
                            color: appColors.textPrimary,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          widget.playlist.title,
                          style: TextStyle(
                            color: appColors.primaryGold,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.close_rounded,
                      color: appColors.textSecondary,
                      size: 24.sp,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              SizedBox(height: 14.h),

              // Real-time Search Input Field
              TextField(
                onChanged: (val) {
                  setState(() {
                    _searchQuery = val;
                  });
                },
                cursorColor: appColors.primaryGold,
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 14.sp,
                ),
                decoration: InputDecoration(
                  hintText: isRtl ? 'ابحث عن الأغنية أو الفنان...' : 'Search device tracks or artists...',
                  hintStyle: TextStyle(
                    color: appColors.textSecondary.withValues(alpha: 0.6),
                    fontSize: 13.sp,
                  ),
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    color: appColors.textSecondary,
                    size: 20.sp,
                  ),
                  filled: true,
                  fillColor: appColors.surfaceContainer,
                  contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14.r),
                    borderSide: BorderSide(
                      color: appColors.outline.withValues(alpha: 0.15),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14.r),
                    borderSide: BorderSide(
                      color: appColors.primaryGold,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 14.h),

              // Tracks List
              if (widget.availableTracks.isEmpty)
                Expanded(
                  child: Center(
                    child: Text(
                      isRtl ? 'لا توجد مقاطع صوتية متوفرة على الجهاز' : 'No audio tracks found on device storage',
                      style: TextStyle(color: appColors.textSecondary, fontSize: 13.sp),
                    ),
                  ),
                )
              else if (filteredTracks.isEmpty)
                Expanded(
                  child: Center(
                    child: Text(
                      isRtl ? 'لم يتم العثور على أغانٍ تطابق بحثك' : 'No tracks match your search query',
                      style: TextStyle(color: appColors.textSecondary, fontSize: 13.sp),
                    ),
                  ),
                )
              else
                Expanded(
                  child: ListView.separated(
                    physics: const BouncingScrollPhysics(),
                    itemCount: filteredTracks.length,
                    separatorBuilder: (context, index) => SizedBox(height: 8.h),
                    itemBuilder: (context, index) {
                      final track = filteredTracks[index];
                      final trackIdStr = track.id.toString();
                      final isAlreadyInPlaylist = widget.existingSongIds.contains(trackIdStr) ||
                          _newlyAddedSongIds.contains(trackIdStr);

                      return Container(
                        decoration: BoxDecoration(
                          color: appColors.surfaceContainer,
                          borderRadius: BorderRadius.circular(14.r),
                          border: Border.all(
                            color: isAlreadyInPlaylist
                                ? appColors.primaryGold.withValues(alpha: 0.3)
                                : appColors.outline.withValues(alpha: 0.1),
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(12.r),
                          child: Row(
                            children: [
                              Container(
                                width: 42.r,
                                height: 42.r,
                                decoration: BoxDecoration(
                                  color: isAlreadyInPlaylist
                                      ? appColors.primaryGold.withValues(alpha: 0.2)
                                      : appColors.surfaceContainerLow,
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                child: Center(
                                  child: Icon(
                                    isAlreadyInPlaylist
                                        ? Icons.check_circle_rounded
                                        : Icons.music_note_rounded,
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
                                      track.title,
                                      style: TextStyle(
                                        color: appColors.textPrimary,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w700,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    SizedBox(height: 2.h),
                                    Text(
                                      '${track.artist} • ${track.durationFormatted}',
                                      style: TextStyle(
                                        color: appColors.textSecondary,
                                        fontSize: 12.sp,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 8.w),
                              ElevatedButton.icon(
                                onPressed: isAlreadyInPlaylist
                                    ? null
                                    : () {
                                        setState(() {
                                          _newlyAddedSongIds.add(trackIdStr);
                                        });
                                        widget.onAddTrack(track);
                                        ScaffoldMessenger.of(context).clearSnackBars();
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              isRtl
                                                  ? 'تمت إضافة "${track.title}" إلى ${widget.playlist.title}'
                                                  : 'Added "${track.title}" to ${widget.playlist.title}',
                                            ),
                                            behavior: SnackBarBehavior.floating,
                                            duration: const Duration(seconds: 2),
                                          ),
                                        );
                                      },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: isAlreadyInPlaylist
                                      ? appColors.surfaceContainerLow
                                      : appColors.primaryGold,
                                  foregroundColor:
                                      isAlreadyInPlaylist ? appColors.textSecondary : Colors.black,
                                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                  elevation: 0,
                                ),
                                icon: Icon(
                                  isAlreadyInPlaylist
                                      ? Icons.check_rounded
                                      : Icons.add_rounded,
                                  size: 16.sp,
                                  color: isAlreadyInPlaylist
                                      ? appColors.primaryGold
                                      : Colors.black,
                                ),
                                label: Text(
                                  isAlreadyInPlaylist
                                      ? (isRtl ? 'تمت الإضافة' : 'Added')
                                      : (isRtl ? 'إضافة' : 'Add'),
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w800,
                                    color: isAlreadyInPlaylist
                                        ? appColors.primaryGold
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ],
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
