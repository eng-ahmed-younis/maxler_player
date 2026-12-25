import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class PlaylistsHeaderActions extends StatelessWidget {
  final String currentSortType;
  final bool isGridView;
  final VoidCallback? onSortTap;
  final VoidCallback? onViewToggleTap;
  final VoidCallback? onNewPlaylistTap;

  const PlaylistsHeaderActions({
    super.key,
    required this.currentSortType,
    required this.isGridView,
    this.onSortTap,
    this.onViewToggleTap,
    this.onNewPlaylistTap,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    final l10n = context.currentLocalizations;
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 12,
      runSpacing: 8,
      children: [
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          children: [
            OutlinedButton.icon(
              onPressed: onSortTap,
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(0, 40),
                foregroundColor: appColors.textPrimary,
                side: BorderSide(
                  color: appColors.outline.withValues(alpha: 0.2),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12),
              ),
              icon: Icon(Icons.swap_vert_rounded, size: 16.sp),
              label: Text(currentSortType),
            ),
            IconButton(
              onPressed: onViewToggleTap,
              tooltip: isGridView ? l10n.showAsList : l10n.showAsGrid,
              style: IconButton.styleFrom(
                backgroundColor: appColors.surfaceContainerLow,
              ),
              icon: Icon(
                isGridView
                    ? Icons.view_list_outlined
                    : Icons.grid_view_outlined,
                color: appColors.textPrimary,
                size: 20.sp,
              ),
            ),
          ],
        ),
        FilledButton.icon(
          onPressed: onNewPlaylistTap,
          icon: const Icon(Icons.add_rounded),
          label: Text(l10n.newPlaylist),
        ),
      ],
    );
  }
}
