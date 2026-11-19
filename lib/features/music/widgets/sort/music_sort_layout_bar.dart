import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_order.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_type.dart';
import 'package:maxler_player/core/ui_models/music_view_mode.dart';
import 'package:maxler_player/features/music/widgets/sort/music_sort_button.dart';
import 'package:maxler_player/features/music/widgets/sort/music_view_mode_button.dart';

class MusicSortLayoutBar extends StatelessWidget {
  final AudioSortType sortType;
  final AudioSortOrder sortOrder;
  final bool isGridView;
  final VoidCallback onSortTap;
  final VoidCallback onToggleGrid;
  final VoidCallback onToggleList;

  const MusicSortLayoutBar({
    super.key,
    required this.sortType,
    required this.sortOrder,
    required this.isGridView,
    required this.onSortTap,
    required this.onToggleGrid,
    required this.onToggleList,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // 1. Sort Type & Order Pill Button
          MusicSortButton(
            sortType: sortType,
            sortOrder: sortOrder,
            onTap: onSortTap,
          ),

          // 2. View Mode Toggle Controls (Grid vs List)
          MusicViewModeButton(
            isGridView: isGridView,
            onViewModeChanged: (mode) {
              if (mode == MusicViewMode.grid) {
                onToggleGrid();
              } else {
                onToggleList();
              }
            },
          ),
        ],
      ),
    );
  }
}
