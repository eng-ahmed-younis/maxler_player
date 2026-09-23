import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/helpers/helpers.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/utils/app_side_effect.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/features/home/screens/widgets/widgets.dart';
import 'package:maxler_player/features/videos/video_player_screen.dart';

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

    return BlocConsumer<HomeBloc, HomeState>(
      listenWhen: (previous, current) =>
          previous.effectId != current.effectId &&
          current.effect == AppSideEffect.showMessage,
      listener: (context, state) {
        UiHelper.showSnackBar(
          context,
          message: context.l10n.rescanSuccessMessage(
            state.audioCount.toString(),
            state.videoCount.toString(),
          ),
          icon: Icons.check_circle_rounded,
        );
      },
      buildWhen: (previous, current) =>
          previous.isScanning != current.isScanning ||
          previous.isFirstRunEmpty != current.isFirstRunEmpty ||
          previous.audioCount != current.audioCount ||
          previous.videoCount != current.videoCount ||
          previous.recentAudios != current.recentAudios ||
          previous.recentVideos != current.recentVideos,
      builder: (context, state) {
        final appColors = context.appColors;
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
              // 0. Active Media Scanning Banner
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: state.isScanning
                    ? HomeScanningBanner(appColors: appColors)
                    : const SizedBox.shrink(),
              ),

              // 1. Greeting & Quick Action Header (Real counts & actions)
              HomeGreetingHeader(
                tracksCount: state.audioCount,
                videosCount: state.videoCount,
                isScanning: state.isScanning,
                onShufflePressed: () {
                  if (state.audioTracks.isNotEmpty) {
                    final shuffled = List<LocalAudioTrack>.from(state.audioTracks)..shuffle();
                    context.read<HomeBloc>().add(HomeEvent.playTrack(
                          track: shuffled.first,
                        ));
                    UiHelper.showSnackBar(
                      context,
                      message: 'Shuffling music library...',
                      icon: Icons.shuffle_rounded,
                      duration: const Duration(seconds: 2),
                    );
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
              verticalSpacing(12),

              // 2. Continue Watching (Recent Videos)
              if (recentVideos.isNotEmpty) ...[
                ContinueWatchingSection(
                  videos: recentVideos,
                  onVideoTap: (video) {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => VideoPlayerScreen(videoFile: video),
                      ),
                    );
                  },
                ),
                verticalSpacing(20),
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
                  onSeeAllTap: () async {
                    await context.push(AppRoutes.history);
                    if (context.mounted) {
                      context.read<HomeBloc>().add(const HomeEvent.loadHomeMedia());
                    }
                  },
                ),
                verticalSpacing(20),
              ],

              // 4. Storage Vault Locations Grid
              HomeVaultLocationsSection(
                onVaultTap: (vault) {
                  if (vault.title.toLowerCase().contains('favorite') ||
                      vault.title.contains('المفضلة')) {
                    context.push(AppRoutes.favorites);
                  }
                },
              ),
              verticalSpacing(16),

              // 6. Maxler Craftsmanship Principles Card
              const HomeCraftsmanshipPrinciplesCard(),
              verticalSpacing(16),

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
              verticalSpacing(24),
            ],
          ),
        );
      },
    );
  }
}
