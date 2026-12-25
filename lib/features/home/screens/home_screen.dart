import 'package:flutter/material.dart';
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
          (current.effect == AppSideEffect.showMessage ||
              current.effect == AppSideEffect.showError ||
              current.effect == AppSideEffect.mediaFileError),
      listener: (context, state) {
        if (state.effect != AppSideEffect.showMessage) {
          final l10n = context.currentLocalizations;
          final playback = state.effect == AppSideEffect.showError;
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(playback ? l10n.unableToPlayAudio : l10n.videoFileUpdateFailed),
            action: playback
                ? SnackBarAction(label: l10n.retry, onPressed: context.read<HomeBloc>().retryPlayback)
                : null,
          ));
          return;
        }
        final appColors = context.appColors;
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: appColors.surfaceContainerHigh,
            behavior: SnackBarBehavior.floating,
            elevation: 8,
            margin: EdgeInsets.all(16.r),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18.r),
              side: BorderSide(
                color: appColors.primaryGold.withValues(alpha: 0.6),
                width: 1.5,
              ),
            ),
            duration: const Duration(seconds: 3),
            content: Row(
              children: [
                Container(
                  width: 38.r,
                  height: 38.r,
                  decoration: BoxDecoration(
                    color: appColors.primaryGold.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: appColors.primaryGold.withValues(alpha: 0.4),
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    Icons.check_circle_rounded,
                    color: appColors.primaryGold,
                    size: 22.sp,
                  ),
                ),
                SizedBox(width: 14.w),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.currentLocalizations.scanCompleteTitle,
                        style: TextStyle(
                          color: appColors.primaryGold,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        context.currentLocalizations.rescanSuccessMessage(
                          state.audioCount.toString(),
                          state.videoCount.toString(),
                        ),
                        style: TextStyle(
                          color: appColors.textPrimary,
                          fontSize: 13.5.sp,
                          fontWeight: FontWeight.w700,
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
          previous.status != current.status ||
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
        final recentVideos = state.recentVideos;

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
                            track: shuffled.first, queue: shuffled,
                          ));
                      ScaffoldMessenger.of(context).clearSnackBars();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(context.currentLocalizations.shufflingMusicLibraryMsg),
                          duration: const Duration(seconds: 2),
                        ),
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
              ),
              SizedBox(height: 12.h),

              if ((state.status == HomeStatus.success ||
                      state.status == HomeStatus.error) &&
                  state.audioCount == 0 &&
                  state.videoCount == 0)
                StartPlayingCard(
                  scanFailed: state.status == HomeStatus.error,
                  onOpenFile: () => context.push(AppRoutes.openLocalMedia),
                  onRescan: () => context.read<HomeBloc>().add(
                    const HomeEvent.scanDeviceStorage(),
                  ),
                ),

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
                  customVaults: [
                    VaultLocationData(
                      title: context.currentLocalizations.internalStorage,
                      subtitle: context.currentLocalizations.tracksCount(state.audioCount.toString()),
                      icon: Icons.phone_android_rounded,
                    ),
                    VaultLocationData(
                      title: context.currentLocalizations.recentlyAdded,
                      subtitle: context.currentLocalizations.tracksCount(state.audioCount.toString()),
                      icon: Icons.folder_special_rounded,
                    ),
                    VaultLocationData(
                      title: context.currentLocalizations.playbackHistory,
                      subtitle: context.currentLocalizations.recentlyPlayedTracks,
                      icon: Icons.history_rounded,
                    ),
                    VaultLocationData(
                      title: context.currentLocalizations.favorites,
                      subtitle: context.currentLocalizations.yourFavorites,
                      icon: Icons.favorite_border_rounded,
                    ),
                  ],
                  onVaultTap: (vault) {
                    if (vault.icon == Icons.favorite_border_rounded) {
                      context.push(AppRoutes.favorites);
                    } else if (vault.icon == Icons.history_rounded) {
                      context.push(AppRoutes.history);
                    } else if (vault.icon == Icons.folder_special_rounded) {
                      context.push(AppRoutes.recentlyAdded);
                    } else {
                      context.read<HomeBloc>().add(const HomeEvent.scanDeviceStorage());
                    }
                  },
                ),
              ),

              SizedBox(height: 16.h),

            ],
          ),
        );
      },
    );
  }
}
