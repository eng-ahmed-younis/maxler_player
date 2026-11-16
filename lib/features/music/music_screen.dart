import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/home/screens/widgets/audio_sort_bottom_sheet.dart';
import 'package:maxler_player/features/music/bloc/music_bloc.dart';
import 'package:maxler_player/features/music/bloc/music_event.dart';
import 'package:maxler_player/features/music/bloc/music_state.dart';
import 'package:maxler_player/features/music/widgets/widgets.dart';

import '../home/screens/bloc/home_bloc.dart';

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
        var tracks = state.filteredTracks;

        // Apply local category filter (All Songs, Albums, Artists, Folders)
        if (_selectedFilterIndex == 1) {
          tracks = List.from(tracks)..sort((a, b) => a.album.compareTo(b.album));
        } else if (_selectedFilterIndex == 2) {
          tracks = List.from(tracks)..sort((a, b) => a.artist.compareTo(b.artist));
        } else if (_selectedFilterIndex == 3) {
          tracks = List.from(tracks)..sort((a, b) => a.path.compareTo(b.path));
        }

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 30.h),
              // section for music player title + number of tracks + albums
              MusicHeaderSection(audioCount: state.audioCount),
              SizedBox(height: 16.h),
              MusicSearchBar(
                controller: _searchController,
                onChanged: (query) {
                  musicBloc.add(MusicEvent.searchMusic(query: query));
                },
              ),
              SizedBox(height: 16.h),
              MusicFilterChips(
                selectedIndex: _selectedFilterIndex,
                onSelected: (index) {
                  setState(() {
                    _selectedFilterIndex = index;
                  });
                },
              ),
              SizedBox(height: 16.h),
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
              SizedBox(height: 12.h),
              if (tracks.isEmpty)
                MusicEmptyState(appColors: appColors)
              else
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
                        separatorBuilder: (context, index) => SizedBox(height: 10.h),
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
              SizedBox(height: 24.h),
            ],
          ),
        );
      },
    );
  }
}
