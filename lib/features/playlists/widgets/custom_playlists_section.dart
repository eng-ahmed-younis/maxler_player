import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_bloc.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_event.dart';
import 'package:maxler_player/features/playlist_details/playlist_details_screen.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_state.dart';

class CustomPlaylistsSection extends StatelessWidget {
  final List<CustomPlaylistItemData> playlists;
  final bool isGridView;
  final VoidCallback? onBatchEditTap;
  final ValueChanged<CustomPlaylistItemData>? onPlaylistPlayTap;
  final ValueChanged<CustomPlaylistItemData>? onPlaylistOptionsTap;

  const CustomPlaylistsSection({
    super.key,
    required this.playlists,
    required this.isGridView,
    this.onBatchEditTap,
    this.onPlaylistPlayTap,
    this.onPlaylistOptionsTap,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header Row (CUSTOM PLAYLISTS (X))
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              context.currentLocalizations.customPlaylistsHeader(
                playlists.length.toString(),
              ),
              style: TextStyle(
                color: appColors.textSecondary,
                fontSize: 11.sp,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.1,
              ),
            ),
            if (onBatchEditTap != null)
              GestureDetector(
                onTap: onBatchEditTap,
                child: Text(
                  context.currentLocalizations.batchEdit,
                  style: TextStyle(
                    color: appColors.primaryGold,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
          ],
        ),
        SizedBox(height: 12.h),

        LayoutBuilder(
          builder: (context, constraints) {
            final gap = 10.w;
            final columns = isGridView && constraints.maxWidth >= 280 ? 2 : 1;
            final width =
                (constraints.maxWidth - gap * (columns - 1)) / columns;
            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [
                for (final playlist in playlists)
                  SizedBox(
                    width: width,
                    child: _buildCustomPlaylistCard(
                      context,
                      appColors,
                      playlist,
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildCustomPlaylistCard(
    BuildContext context,
    AppThemeColors appColors,
    CustomPlaylistItemData playlist,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(
          color: appColors.outline.withValues(alpha: 0.12),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: appColors.primaryGold.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(18.r),
        child: InkWell(
          onTap: () async {
            await Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => PlaylistDetailsScreen(playlist: playlist),
              ),
            );
            if (context.mounted) {
              context.read<PlaylistsBloc>().add(const LoadPlaylistsEvent());
            }
          },
          borderRadius: BorderRadius.circular(18.r),
          child: Padding(
            padding: EdgeInsets.all(12.r),
            child: Row(
              children: [
                // Playlist Artwork Thumbnail Box (Sleek Gradient Container)
                Container(
                  width: 54.r,
                  height: 54.r,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14.r),
                    color: appColors.surfaceContainer,
                    border: Border.all(
                      color: appColors.primaryGold.withValues(alpha: 0.35),
                      width: 1.2,
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.queue_music_outlined,
                      color: appColors.primaryGold,
                      size: 26.sp,
                    ),
                  ),
                ),
                SizedBox(width: 14.w),

                // Title, Tracks/Duration Info & Curated Badge
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        playlist.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: appColors.textPrimary,
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 3.h),
                      Text(
                        playlist.tracksInfo,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: appColors.textSecondary,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 8.w),

                // Play Circle Action Button
                if (onPlaylistPlayTap != null)
                  GestureDetector(
                    onTap: () => onPlaylistPlayTap?.call(playlist),
                    child: Container(
                      width: 38.r,
                      height: 38.r,
                      decoration: BoxDecoration(
                        color: appColors.surfaceContainer,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: appColors.primaryGold.withValues(alpha: 0.4),
                          width: 1,
                        ),
                      ),
                      child: Icon(
                        Icons.play_arrow_rounded,
                        color: appColors.primaryGold,
                        size: 22.sp,
                      ),
                    ),
                  ),
                if (onPlaylistOptionsTap != null) ...[
                  SizedBox(width: 6.w),
                  GestureDetector(
                    onTap: () => onPlaylistOptionsTap?.call(playlist),
                    child: Icon(
                      Icons.more_vert_rounded,
                      color: appColors.textSecondary,
                      size: 20.sp,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
