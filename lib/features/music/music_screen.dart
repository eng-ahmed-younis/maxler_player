import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/helpers/helpers.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/home/screens/widgets/audio_sort_bottom_sheet.dart';
import 'package:maxler_player/features/music/bloc/music_bloc.dart';
import 'package:maxler_player/features/music/bloc/music_event.dart';
import 'package:maxler_player/features/music/bloc/music_state.dart';
import 'package:maxler_player/features/music/widgets/widgets.dart';

import '../home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class MusicScreen extends StatefulWidget {
  final VoidCallback? onPlayTrack;

  const MusicScreen({super.key, this.onPlayTrack});

  @override
  State<MusicScreen> createState() => _MusicScreenState();
}

class _MusicScreenState extends State<MusicScreen>
    with AutomaticKeepAliveClientMixin {
  int _selectedFilterIndex = 0;
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  bool get wantKeepAlive => true;

  Map<String, List<LocalAudioTrack>> _groupTracks(
      List<LocalAudioTrack> tracks, int filterIndex) {
    final map = <String, List<LocalAudioTrack>>{};
    for (var track in tracks) {
      String key;
      if (filterIndex == 1) {
        key = track.album.isNotEmpty ? track.album : 'Unknown Album';
      } else if (filterIndex == 2) {
        key = track.artist.isNotEmpty ? track.artist : 'Unknown Artist';
      } else if (filterIndex == 3) {
        final lastSlash = track.path.lastIndexOf('/');
        final dirPath = lastSlash != -1 ? track.path.substring(0, lastSlash) : 'Storage';
        final folderName = dirPath.split('/').last;
        key = folderName.isNotEmpty ? folderName : 'Internal Storage';
      } else {
        key = 'All Songs';
      }
      map.putIfAbsent(key, () => []).add(track);
    }
    return map;
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final appColors = context.appColors;
    final homeState = context.watch<HomeBloc>().state;
    final activeTrack = homeState.activePlayingTrack;
    final isAudioPlaying = homeState.isAudioPlaying;

    return BlocBuilder<MusicBloc, MusicState>(
      builder: (context, state) {
        final musicBloc = context.read<MusicBloc>();
        final tracks = state.filteredTracks;
        final groupedTracks = _selectedFilterIndex > 0
            ? _groupTracks(tracks, _selectedFilterIndex)
            : null;

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              verticalSpacing(16),
              MusicHeaderSection(audioCount: state.audioCount),
              verticalSpacing(16),
              MusicSearchBar(
                controller: _searchController,
                onChanged: (query) {
                  musicBloc.add(MusicEvent.searchMusic(query: query));
                },
                onClear: () {
                  musicBloc.add(const MusicEvent.searchMusic(query: ''));
                },
              ),
              verticalSpacing(16),
              MusicFilterChips(
                selectedIndex: _selectedFilterIndex,
                onSelected: (index) {
                  setState(() {
                    _selectedFilterIndex = index; // Resets or switches to selected folder/artist/album view
                  });
                },
              ),
              verticalSpacing(16),
              MusicSortLayoutBar(
                sortType: state.currentSortType,
                sortOrder: state.currentSortOrder,
                isGridView: state.isGridView,
                onSortTap: () async {
                  final result = await AudioSortBottomSheet.show(
                    context: context,
                    currentSortType: state.currentSortType,
                    currentSortOrder: state.currentSortOrder,
                  );
                  if (result != null && context.mounted) {
                    musicBloc.add(MusicEvent.sortAudioMedia(
                          sortType: result.sortType,
                          sortOrder: result.sortOrder,
                        ));
                  }
                },
                onToggleGrid: () {
                  if (!state.isGridView) {
                    musicBloc.add(const MusicEvent.toggleGridView());
                  }
                },
                onToggleList: () {
                  if (state.isGridView) {
                    musicBloc.add(const MusicEvent.toggleGridView());
                  }
                },
              ),
              verticalSpacing(12),
              if (tracks.isEmpty)
                MusicEmptyState(appColors: appColors)
              else if (groupedTracks != null)
                // Grouped Folder / Artist / Album view
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  itemCount: groupedTracks.keys.length,
                  separatorBuilder: (context, index) => verticalSpacing(12),
                  itemBuilder: (context, index) {
                    final groupKey = groupedTracks.keys.elementAt(index);
                    final groupList = groupedTracks[groupKey]!;
                    return _buildFolderGroupCard(
                      context,
                      appColors,
                      groupKey,
                      groupList,
                      activeTrack,
                      isAudioPlaying,
                      musicBloc,
                    );
                  },
                )
              else
                // Default All Songs View
                state.isGridView
                    ? GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12.w,
                          mainAxisSpacing: 12.h,
                          childAspectRatio: 0.8,
                        ),
                        itemCount: tracks.length,
                        itemBuilder: (context, index) {
                          final track = tracks[index];
                          final isActive = activeTrack?.id == track.id;
                          return MusicGridTrackCard(
                            appColors: appColors,
                            track: track,
                            isActive: isActive,
                            isPlaying: isActive && isAudioPlaying,
                            onTap: () {
                              musicBloc.add(MusicEvent.playTrack(track: track));
                              context.read<HomeBloc>().add(HomeEvent.playTrack(track: track));
                              widget.onPlayTrack?.call();
                            },
                          );
                        },
                      )
                    : ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        itemCount: tracks.length,
                        separatorBuilder: (context, index) => verticalSpacing(10),
                        itemBuilder: (context, index) {
                          final track = tracks[index];
                          final isActive = activeTrack?.id == track.id;
                          return MusicTrackCard(
                            appColors: appColors,
                            track: track,
                            isActive: isActive,
                            isPlaying: isActive && isAudioPlaying,
                            onTap: () {
                              musicBloc.add(MusicEvent.playTrack(track: track));
                              context.read<HomeBloc>().add(HomeEvent.playTrack(track: track));
                              widget.onPlayTrack?.call();
                            },
                          );
                        },
                      ),
              verticalSpacing(24),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFolderGroupCard(
    BuildContext context,
    AppThemeColors appColors,
    String groupName,
    List<LocalAudioTrack> groupTracks,
    LocalAudioTrack? activeTrack,
    bool isAudioPlaying,
    MusicBloc musicBloc,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: appColors.outline.withValues(alpha: 0.15),
          width: 1,
        ),
      ),
      child: ExpansionTile(
        tilePadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
        childrenPadding: EdgeInsets.only(bottom: 12.h),
        collapsedIconColor: appColors.primaryGold,
        iconColor: appColors.primaryGold,
        leading: Container(
          width: 42.r,
          height: 42.r,
          decoration: BoxDecoration(
            color: appColors.surfaceContainer,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: appColors.primaryGold.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Icon(
            _selectedFilterIndex == 3
                ? Icons.folder_rounded
                : (_selectedFilterIndex == 2
                    ? Icons.person_rounded
                    : Icons.album_rounded),
            color: appColors.primaryGold,
            size: 22.sp,
          ),
        ),
        title: Text(
          groupName,
          style: TextStyle(
            color: appColors.textPrimary,
            fontSize: 15.sp,
            fontWeight: AppFontWeight.bold,
          ),
        ),
        subtitle: Text(
          '${groupTracks.length} tracks',
          style: TextStyle(
            color: appColors.textSecondary,
            fontSize: 12.sp,
            fontWeight: AppFontWeight.medium,
          ),
        ),
        children: groupTracks.map((track) {
          final isActive = activeTrack?.id == track.id;
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
            child: MusicTrackCard(
              appColors: appColors,
              track: track,
              isActive: isActive,
              isPlaying: isActive && isAudioPlaying,
              onTap: () {
                musicBloc.add(MusicEvent.playTrack(track: track));
                context.read<HomeBloc>().add(HomeEvent.playTrack(track: track));
                widget.onPlayTrack?.call();
              },
            ),
          );
        }).toList(),
      ),
    );
  }
}
