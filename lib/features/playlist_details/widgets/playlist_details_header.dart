import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/playlist_details/widgets/picker/Image_source_picker_sheet.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_state.dart';

class PlaylistDetailsHeader extends StatelessWidget {
  final CustomPlaylistItemData playlist;
  final int songCount;
  final String? customImagePath;
  final ValueChanged<String>? onImagePicked;
  final VoidCallback? onPlayAllTap;
  final VoidCallback? onAddTracksTap;

  const PlaylistDetailsHeader({
    super.key,
    required this.playlist,
    required this.songCount,
    this.customImagePath,
    this.onImagePicked,
    this.onPlayAllTap,
    this.onAddTracksTap,
  });

  Future<void> _pickImage(BuildContext context) async {
    final imageSource = await ImageSourcePickerSheet.show(context);
    if (imageSource == null) return;
    final image = await ImagePicker().pickImage(source: imageSource);

    if (image != null && onImagePicked != null) {
      onImagePicked?.call(image.path);
    }
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.currentLocalizations;

    final gradientColors = (playlist.thumbnailGradient.length >= 2)
        ? playlist.thumbnailGradient
        : const [Color(0xFF2C2214), Color(0xFF14100B)];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(22.r),
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(
          color: appColors.primaryGold.withValues(alpha: 0.25),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: appColors.primaryGold.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Playlist Cover Thumbnail Box with Glowing Aura & Image Picker
          GestureDetector(
            onTap: () => _pickImage(context),
            child: Stack(
              alignment: Alignment.bottomRight,
              children: [
                Container(
                  width: 96.r,
                  height: 96.r,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22.r),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: gradientColors,
                    ),
                    border: Border.all(
                      color: appColors.primaryGold.withValues(alpha: 0.5),
                      width: 1.8,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: appColors.primaryGold.withValues(alpha: 0.25),
                        blurRadius: 18,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: customImagePath != null && customImagePath!.isNotEmpty
                      ? Image.file(
                          File(customImagePath!),
                          fit: BoxFit.cover,
                        )
                      : Center(
                          child: Icon(
                            playlist.thumbnailIcon,
                            color: appColors.primaryGold,
                            size: 42.sp,
                          ),
                        ),
                ),
                Container(
                  padding: EdgeInsets.all(6.r),
                  decoration: BoxDecoration(
                    color: appColors.primaryGold,
                    shape: BoxShape.circle,
                    border: Border.all(color: appColors.surface, width: 2),
                  ),
                  child: Icon(
                    Icons.camera_alt_rounded,
                    color: Colors.black,
                    size: 14.sp,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16.h),

          // Title & Track Count Info
          Text(
            playlist.title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: appColors.textPrimary,
              fontSize: 22.sp,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.4,
            ),
          ),
          SizedBox(height: 6.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: appColors.primaryGold.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(
                color: appColors.primaryGold.withValues(alpha: 0.3),
              ),
            ),
            child: Text(
              '${l10n.tracksCount(songCount.toString())} • Custom Vault',
              style: TextStyle(
                color: appColors.primaryGold,
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
              ),
            ),
          ),
          SizedBox(height: 20.h),

          // Action Buttons Row (Play All & Add Tracks)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: songCount > 0 ? onPlayAllTap : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appColors.primaryGold,
                    foregroundColor: Colors.black,
                    padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 13.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                    elevation: 4,
                    shadowColor: appColors.primaryGold.withValues(alpha: 0.4),
                  ),
                  icon: const Icon(Icons.play_arrow_rounded, color: Colors.black),
                  label: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      l10n.playTrack,
                      style: TextStyle(fontSize: 12.5.sp, fontWeight: FontWeight.w800),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onAddTracksTap,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: appColors.primaryGold,
                    side: BorderSide(color: appColors.primaryGold.withValues(alpha: 0.6), width: 1.2),
                    padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 13.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                  ),
                  icon: const Icon(Icons.add_rounded),
                  label: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      l10n.addTracksToPlaylist,
                      style: TextStyle(fontSize: 12.5.sp, fontWeight: FontWeight.w800),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
