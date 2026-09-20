import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/features/home/screens/widgets/widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return BlocBuilder<HomeBloc, HomeState>(
      buildWhen: (previous, current) =>
          previous.isFirstRunEmpty != current.isFirstRunEmpty ||
          previous.audioCount != current.audioCount ||
          previous.videoCount != current.videoCount ||
          previous.recentAudios != current.recentAudios ||
          previous.recentVideos != current.recentVideos,
      builder: (context, state) {
        final recentAudios = state.recentAudios.isNotEmpty
            ? state.recentAudios
            : state.audioTracks;
        final recentVideos = state.recentVideos.isNotEmpty
            ? state.recentVideos
            : state.videoFiles;

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Greeting & Quick Action Header (Real counts & actions)
              HomeGreetingHeader(
                tracksCount: state.audioCount,
                videosCount: state.videoCount,
                onShufflePressed: () {
                  if (state.audioTracks.isNotEmpty) {
                    context.read<HomeBloc>().add(HomeEvent.playTrack(
                          track: state.audioTracks.first,
                        ));
                  } else {
                    context
                        .read<HomeBloc>()
                        .add(const HomeEvent.scanDeviceStorage());
                  }
                },
                onRescanPressed: () {
                  context
                      .read<HomeBloc>()
                      .add(const HomeEvent.scanDeviceStorage());
                },
              ),
              SizedBox(height: 12.h),

              // 2. Continue Watching (Recent Videos)
              if (recentVideos.isNotEmpty) ...[
                ContinueWatchingSection(
                  videos: recentVideos,
                  onVideoTap: (video) {
                    // Handle video play
                  },
                ),
                SizedBox(height: 20.h),
              ],

              // 3. Jump Back In (Recent Audio Tracks)
              if (recentAudios.isNotEmpty) ...[
                JumpBackInSection(
                  tracks: recentAudios,
                  onTrackTap: (track) {
                    context
                        .read<HomeBloc>()
                        .add(HomeEvent.playTrack(track: track));
                  },
                  onSeeAllTap: () {
                    // See all tracks
                  },
                ),
                SizedBox(height: 20.h),
              ],

              // 4. Storage Vault Locations Grid
              HomeVaultLocationsSection(
                onVaultTap: (vault) {
                  // Handle vault navigation
                },
              ),
              SizedBox(height: 16.h),

              // 5. Media Categories Section
              HomeMediaCategoriesSection(
                onCategoryActionTap: (category) {
                  context
                      .read<HomeBloc>()
                      .add(const HomeEvent.scanDeviceStorage());
                },
              ),
              SizedBox(height: 16.h),

              // 6. Maxler Craftsmanship Principles Card
              const HomeCraftsmanshipPrinciplesCard(),
              SizedBox(height: 16.h),

              // 7. Acoustic Tone Generator Test Card
              HomeAcousticTestCard(
                onRunTestPressed: () {
                  const testToneTrack = LocalAudioTrack(
                    id: 999,
                    title: '1kHz Acoustic Frequency Test Tone',
                    artist: 'Maxler Acoustic Engine',
                    album: 'Acoustic DAC Test',
                    durationMs: 4000,
                    path: '',
                    fileSize: 352844,
                    fileFormat: 'wav',
                    bitrate: 1411000,
                    sampleRate: 44100,
                  );
                  context.read<HomeBloc>().add(
                        const HomeEvent.playTrack(track: testToneTrack),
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
