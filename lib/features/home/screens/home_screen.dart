import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/features/home/screens/widgets/widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (state.isFirstRunEmpty) ...[
                // --- Case 1: First Run / Unindexed Media View (Mockup Design) ---
                HomeFirstRunWelcomeSection(
                  onScanStoragePressed: () {
                    context
                        .read<HomeBloc>()
                        .add(const HomeEvent.scanDeviceStorage());
                  },
                  onSelectFoldersPressed: () {
                    // Handle select specific folders
                  },
                ),
                SizedBox(height: 12.h),

                // Vault Locations Section
                HomeVaultLocationsSection(
                  onVaultTap: (vault) {
                    // Handle vault navigation
                  },
                ),
                SizedBox(height: 12.h),

                // Media Categories Section
                HomeMediaCategoriesSection(
                  onCategoryActionTap: (category) {
                    context
                        .read<HomeBloc>()
                        .add(const HomeEvent.scanDeviceStorage());
                  },
                ),
                SizedBox(height: 12.h),

                // Maxler Craftsmanship Principles Card
                const HomeCraftsmanshipPrinciplesCard(),
                SizedBox(height: 12.h),

                // Acoustic Test / Synthetic Tone Generator Card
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
              ] else ...[
                // --- Case 2: Populated Real Media View ---
                HomeGreetingHeader(
                  tracksCount: state.audioCount,
                  videosCount: state.videoCount,
                  onShufflePressed: () {
                    if (state.audioTracks.isNotEmpty) {
                      context.read<HomeBloc>().add(HomeEvent.playTrack(
                            track: state.audioTracks.first,
                          ));
                    }
                  },
                  onRescanPressed: () {
                    context
                        .read<HomeBloc>()
                        .add(const HomeEvent.scanDeviceStorage());
                  },
                ),
                SizedBox(height: 12.h),

                // Continue Watching Section (Real On-Device Videos)
                ContinueWatchingSection(
                  videos: state.recentVideos.isNotEmpty
                      ? state.recentVideos
                      : state.videoFiles,
                  onVideoTap: (video) {
                    // Handle video play
                  },
                ),
                SizedBox(height: 20.h),

                // Jump Back In Section (Real On-Device Audio Tracks)
                JumpBackInSection(
                  tracks: state.recentAudios.isNotEmpty
                      ? state.recentAudios
                      : state.audioTracks,
                  onTrackTap: (track) {
                    context
                        .read<HomeBloc>()
                        .add(HomeEvent.playTrack(track: track));
                  },
                  onSeeAllTap: () {
                    // Handle see all
                  },
                ),
                SizedBox(height: 20.h),

                // Device Storage & Vaults Grid
                DeviceVaultsSection(
                  onVaultTap: (vault) {
                    // Handle vault navigation
                  },
                ),
                SizedBox(height: 20.h),

                // Heavy Rotation Section
                HeavyRotationSection(
                  onArtistTap: (artist) {
                    // Handle artist selection
                  },
                ),
                SizedBox(height: 24.h),
              ],
            ],
          ),
        );
      },
    );
  }
}
