import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/utils/app_share_helper.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/features/playlists/widgets/add_to_playlist_bottom_sheet.dart';

class NowPlayingOptionsSheet extends StatelessWidget {
  final String title;
  final String artist;

  const NowPlayingOptionsSheet({
    super.key,
    this.title = 'Midnight Echoes',
    this.artist = 'Aura Nova',
  });

  static Future<void> show(BuildContext context, {String? title, String? artist}) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => NowPlayingOptionsSheet(
        title: title ?? 'Midnight Echoes',
        artist: artist ?? 'Aura Nova',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    final options = [
      _OptionItem(
        icon: Icons.playlist_add_rounded,
        label: context.currentLocalizations.addToPlaylist,
        onTap: () {
          Navigator.pop(context);
          final activeTrack = context.read<HomeBloc>().state.activePlayingTrack ??
              LocalAudioTrack(
                id: 0,
                title: title,
                artist: artist,
                album: 'Now Playing',
                durationMs: 180000,
                path: '',
                fileSize: 1024,
                fileFormat: 'MP3',
              );
          AddToPlaylistBottomSheet.show(context: context, track: activeTrack);
        },
      ),
      _OptionItem(
        icon: Icons.person_outline_rounded,
        label: context.currentLocalizations.viewArtist(artist),
        onTap: () {
          Navigator.pop(context);
        },
      ),
      _OptionItem(
        icon: Icons.album_outlined,
        label: context.currentLocalizations.viewAlbum,
        onTap: () {
          Navigator.pop(context);
        },
      ),
      _OptionItem(
        icon: Icons.info_outline_rounded,
        label: '${context.currentLocalizations.audioFormatSpecs} (FLAC 96kHz/24-Bit)',
        onTap: () {
          Navigator.pop(context);
        },
      ),
      _OptionItem(
        icon: Icons.share_outlined,
        label: context.currentLocalizations.shareTrack,
        onTap: () async {
          Navigator.pop(context);
          final activeTrack = context.read<HomeBloc>().state.activePlayingTrack ??
              LocalAudioTrack(
                id: 0,
                title: title,
                artist: artist,
                album: 'Now Playing',
                durationMs: 180000,
                path: '',
                fileSize: 1024,
                fileFormat: 'MP3',
              );
          await AppShareHelper.shareAudioTrack(activeTrack);
        },
      ),
      _OptionItem(
        icon: Icons.delete_outline_rounded,
        label: context.currentLocalizations.deleteFromDeviceStorage,
        isDestructive: true,
        onTap: () {
          Navigator.pop(context);
        },
      ),
    ];

    return Container(
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        border: Border.all(
          color: appColors.primaryGold.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 12.h),
          Container(
            width: 36.w,
            height: 4.h,
            decoration: BoxDecoration(
              color: appColors.outline.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
          SizedBox(height: 16.h),

          // Track Header Preview
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Row(
              children: [
                Container(
                  width: 48.r,
                  height: 48.r,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: appColors.surfaceContainer,
                    border: Border.all(
                      color: appColors.primaryGold.withValues(alpha: 0.3),
                      width: 1,
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.graphic_eq_rounded,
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
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: appColors.textPrimary,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        artist,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: appColors.textSecondary,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Divider(
            color: appColors.outline.withValues(alpha: 0.1),
            height: 20.h,
          ),

          // Options List
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            itemCount: options.length,
            separatorBuilder: (context, index) => SizedBox(height: 4.h),
            itemBuilder: (context, index) {
              final opt = options[index];
              return ListTile(
                onTap: opt.onTap,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                leading: Icon(
                  opt.icon,
                  color: opt.isDestructive
                      ? appColors.errorState
                      : appColors.primaryGold,
                  size: 22.sp,
                ),
                title: Text(
                  opt.label,
                  style: TextStyle(
                    color: opt.isDestructive
                        ? appColors.errorState
                        : appColors.textPrimary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              );
            },
          ),
          SizedBox(height: 20.h),
        ],
      ),
    );
  }
}

class _OptionItem {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isDestructive;

  const _OptionItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isDestructive = false,
  });
}
