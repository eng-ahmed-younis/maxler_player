import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/utils/app_side_effect.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/widgets/fade_slide_in.dart';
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
        final appColors = context.appColors;
        HapticFeedback.lightImpact();
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: appColors.surfaceContainerLow,
            behavior: SnackBarBehavior.floating,
            margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            elevation: 10,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
              side: BorderSide(
                color: appColors.primaryGold.withValues(alpha: 0.5),
                width: 1.2,
              ),
            ),
            duration: const Duration(seconds: 4),
            content: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8.r),
                  decoration: BoxDecoration(
                    color: appColors.primaryGold.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: appColors.primaryGold.withValues(alpha: 0.4),
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    Icons.verified_rounded,
                    color: appColors.primaryGold,
                    size: 20.sp,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.currentLocalizations.vaultSyncComplete,
                        style: TextStyle(
                          color: appColors.textPrimary,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        context.currentLocalizations.rescanSuccessMessage(
                          state.audioCount.toString(),
                          state.videoCount.toString(),
                        ),
                        style: TextStyle(
                          color: appColors.textSecondary,
                          fontSize: 11.5.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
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
              FadeSlideIn(
                delay: const Duration(milliseconds: 50),
                child: HomeGreetingHeader(
                  tracksCount: state.audioCount,
                  videosCount: state.videoCount,
                  isScanning: state.isScanning,
                  onShufflePressed: () {
                    if (state.audioTracks.isNotEmpty) {
                      final shuffled = List<LocalAudioTrack>.from(state.audioTracks)..shuffle();
                      context.read<HomeBloc>().add(HomeEvent.playTrack(
                            track: shuffled.first,
                          ));
                      ScaffoldMessenger.of(context).clearSnackBars();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Shuffling music library...'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    } else {
                      context
                          .read<HomeBloc>()
                          .add(const HomeEvent.scanDeviceStorage());
                    }
                  },
                  onRescanPressed: () {
                    HapticFeedback.selectionClick();
                    context
                        .read<HomeBloc>()
                        .add(const HomeEvent.scanDeviceStorage());
                  },
                ),
              ),
              SizedBox(height: 12.h),

              // 2. Continue Watching (Recent Videos)
              if (recentVideos.isNotEmpty) ...[
                FadeSlideIn(
                  delay: const Duration(milliseconds: 100),
                  child: ContinueWatchingSection(
                    videos: recentVideos,
                    onVideoTap: (video) {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => VideoPlayerScreen(videoFile: video),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 20.h),
              ],

              // 3. Jump Back In (Recent Audio Tracks)
              if (recentAudios.isNotEmpty) ...[
                FadeSlideIn(
                  delay: const Duration(milliseconds: 150),
                  child: JumpBackInSection(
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
                ),
                SizedBox(height: 20.h),
              ],

              // 4. Storage Vault Locations Grid
              FadeSlideIn(
                delay: const Duration(milliseconds: 200),
                child: HomeVaultLocationsSection(
                  onVaultTap: (vault) {
                    if (vault.title.toLowerCase().contains('favorite') ||
                        vault.title.contains('المفضلة')) {
                      context.push(AppRoutes.favorites);
                    }
                  },
                ),
              ),

              SizedBox(height: 16.h),

              // 7. Acoustic Tone Generator Test Card
              const FadeSlideIn(
                delay: Duration(milliseconds: 250),
                child: SoundCheckCard(),
              ),
              SizedBox(height: 24.h),
            ],
          ),
        );
      },
    );
  }
}
