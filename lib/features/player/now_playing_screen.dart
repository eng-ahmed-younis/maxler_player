import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/helpers/helpers.dart';
import 'package:on_audio_query/on_audio_query.dart';
import 'package:maxler_player/core/service/audio/api/audio_player_service.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/theme/system/app_system_bar_style.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/features/player/bloc/now_playing_bloc.dart';
import 'package:maxler_player/features/player/bloc/now_playing_event.dart';
import 'package:maxler_player/features/player/bloc/now_playing_state.dart';
import 'package:maxler_player/features/player/widgets/now_playing_album_card.dart';
import 'package:maxler_player/features/player/widgets/now_playing_controls.dart';
import 'package:maxler_player/features/player/widgets/now_playing_eq_sheet.dart';
import 'package:maxler_player/features/player/widgets/now_playing_lyrics_sheet.dart';
import 'package:maxler_player/features/player/widgets/now_playing_options_sheet.dart';
import 'package:maxler_player/features/player/widgets/now_playing_progress_bar.dart';
import 'package:maxler_player/features/player/widgets/now_playing_quick_pills.dart';
import 'package:maxler_player/features/player/widgets/now_playing_queue_sheet.dart';
import 'package:maxler_player/features/player/widgets/now_playing_timer_sheet.dart';
import 'package:maxler_player/features/player/widgets/now_playing_track_info.dart';
import 'package:maxler_player/features/player/widgets/now_playing_up_next_hint.dart';
import 'package:maxler_player/features/player/widgets/now_playing_volume_bar.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class NowPlayingScreen extends StatelessWidget {
  const NowPlayingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => serviceLocator<NowPlayingBloc>(),
      child: const _NowPlayingView(),
    );
  }
}

class _NowPlayingView extends StatefulWidget {
  const _NowPlayingView();

  @override
  State<_NowPlayingView> createState() => _NowPlayingViewState();
}

class _NowPlayingViewState extends State<_NowPlayingView> {
  void _showSnackBar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final audioPlayerService = serviceLocator<AudioPlayerService>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppSystemBarStyle.styleFor(context),
      child: BlocConsumer<NowPlayingBloc, NowPlayingState>(
        listenWhen: (previous, current) => previous.effectId != current.effectId,
        listener: (context, state) {
          if (state.snackBarMessage != null) {
            _showSnackBar(state.snackBarMessage!);
          }
        },
        builder: (context, nowPlayingState) {
          return BlocBuilder<HomeBloc, HomeState>(
            builder: (context, homeState) {
              final activeTrack = homeState.activePlayingTrack;
              if (activeTrack != null) {
                context.read<NowPlayingBloc>().add(
                      CheckFavoriteEvent(songId: activeTrack.id.toString()),
                    );
              }
              final isPlaying = homeState.isAudioPlaying;

              final title = activeTrack?.title ?? 'Aura Nova';
              final artist = activeTrack?.artist ?? 'Aura Nova';
              final album = activeTrack?.album ?? 'Maxler High-Res Studio';
              final formatSpec = activeTrack != null
                  ? '${activeTrack.fileFormat.toUpperCase()} ${activeTrack.formattedAudioSpec}'
                  : 'FLAC 96KHZ/24-BIT';

              return Scaffold(
                backgroundColor: appColors.surface,
                body: Stack(
                  children: [
                    // 1. Blurred Ambient Album Art Background
                    if (activeTrack != null)
                      Positioned.fill(
                        child: ImageFiltered(
                          imageFilter: ImageFilter.blur(sigmaX: 55, sigmaY: 55),
                          child: QueryArtworkWidget(
                            id: activeTrack.id,
                            type: ArtworkType.AUDIO,
                            artworkWidth: double.infinity,
                            artworkHeight: double.infinity,
                            artworkFit: BoxFit.cover,
                            nullArtworkWidget: Container(color: appColors.surface),
                          ),
                        ),
                      ),

                    // Theme-Adaptive Overlay for Legibility
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: isDark
                                ? [
                                    Colors.black.withValues(alpha: 0.65),
                                    Colors.black.withValues(alpha: 0.84),
                                    Colors.black.withValues(alpha: 0.96),
                                  ]
                                : [
                                    appColors.surface.withValues(alpha: 0.85),
                                    appColors.surface.withValues(alpha: 0.92),
                                    appColors.surface,
                                  ],
                          ),
                        ),
                      ),
                    ),

                    // 2. Foreground Content
                    SafeArea(
                      child: Column(
                        children: [
                          // Top Bar Header
                          _buildTopBar(
                            context,
                            appColors,
                            title: title,
                            artist: artist,
                          ),
                          SizedBox(height: 8.h),

                          // Scrollable Center Body
                          Expanded(
                            child: SingleChildScrollView(
                              physics: const BouncingScrollPhysics(),
                              child: Column(
                                children: [
                                  SizedBox(height: 4.h),

                                  // Center Artwork Card with Glow
                                  NowPlayingAlbumCard(
                                    activeTrack: activeTrack,
                                    formatSpec: formatSpec,
                                    isPlaying: isPlaying,
                                  ),
                                  verticalSpacing(16),

                                  // Track Metadata Info & Favorite Button
                                  NowPlayingTrackInfo(
                                    title: title,
                                    artist: artist,
                                    album: album,
                                    badgeText: context.l10n.losslessBadge,
                                    isFavorite: nowPlayingState.isFavorite,
                                    onFavoriteToggle: () {
                                      if (activeTrack != null) {
                                        context.read<NowPlayingBloc>().add(
                                              ToggleFavoriteEvent(
                                                songId: activeTrack.id.toString(),
                                                title: activeTrack.title,
                                                artist: activeTrack.artist,
                                              ),
                                            );
                                      }
                                    },
                                  ),
                                  SizedBox(height: 8.h),

                                  // Real-time Progress Bar & Time Labels
                                  StreamBuilder<Duration>(
                                    stream: audioPlayerService.positionStream,
                                    builder: (context, positionSnapshot) {
                                      return StreamBuilder<Duration?>(
                                        stream: audioPlayerService.durationStream,
                                        builder: (context, durationSnapshot) {
                                          final currentPosMs = (positionSnapshot
                                                      .data?.inMilliseconds ??
                                                  0)
                                              .toDouble();

                                          final fallbackDurationMs =
                                              activeTrack?.durationMs != null &&
                                                      activeTrack!.durationMs > 0
                                                  ? activeTrack.durationMs.toDouble()
                                                  : 242000.0;

                                          final totalDurationMs = durationSnapshot
                                                      .data?.inMilliseconds !=
                                                  null
                                              ? durationSnapshot.data!.inMilliseconds
                                                  .toDouble()
                                              : fallbackDurationMs;

                                          return NowPlayingProgressBar(
                                            currentPositionMs: currentPosMs,
                                            totalDurationMs: totalDurationMs,
                                            onSeek: (newPosMs) {
                                              context.read<HomeBloc>().add(
                                                    HomeEvent.seekTo(
                                                      position: Duration(
                                                        milliseconds: newPosMs.round(),
                                                      ),
                                                    ),
                                                  );
                                            },
                                          );
                                        },
                                      );
                                    },
                                  ),
                                  SizedBox(height: 4.h),

                                  // Audio Volume Control Bar
                                  StreamBuilder<double>(
                                    stream: audioPlayerService.volumeStream,
                                    initialData: homeState.volume,
                                    builder: (context, volumeSnapshot) {
                                      final currentVol =
                                          volumeSnapshot.data ?? homeState.volume;

                                      return NowPlayingVolumeBar(
                                        volume: currentVol,
                                        onVolumeChanged: (newVol) {
                                          context.read<HomeBloc>().add(
                                                HomeEvent.setVolume(volume: newVol),
                                              );
                                        },
                                      );
                                    },
                                  ),
                                  SizedBox(height: 8.h),

                                  // Playback Controls Row (Shuffle, Previous, Play/Pause, Next, Repeat)
                                  NowPlayingControls(
                                    isPlaying: isPlaying,
                                    isShuffle: nowPlayingState.isShuffle,
                                    isRepeat: nowPlayingState.isRepeat,
                                    onPlayPausePressed: () {
                                      context
                                          .read<HomeBloc>()
                                          .add(const HomeEvent.togglePlayPause());
                                    },
                                    onPreviousPressed: () {
                                      context
                                          .read<HomeBloc>()
                                          .add(const HomeEvent.playPreviousTrack());
                                    },
                                    onNextPressed: () {
                                      context
                                          .read<HomeBloc>()
                                          .add(const HomeEvent.playNextTrack());
                                    },
                                    onShuffleToggle: () {
                                      context.read<NowPlayingBloc>().add(
                                            const ToggleShuffleEvent(),
                                          );
                                    },
                                    onRepeatToggle: () {
                                      context.read<NowPlayingBloc>().add(
                                            const ToggleRepeatEvent(),
                                          );
                                    },
                                  ),
                                  SizedBox(height: 12.h),

                                  // Quick Action Pills
                                  NowPlayingQuickPills(
                                    eqPreset: context.l10n.eqPreset,
                                    sleepTimerText: nowPlayingState.sleepTimerText,
                                    onEqPressed: () {
                                      NowPlayingEqSheet.show(context);
                                    },
                                    onTimerPressed: () {
                                      NowPlayingTimerSheet.show(
                                        context,
                                        onTimerSelected: (timer) {
                                          Duration? duration;
                                          bool endOfTrack = false;
                                          if (timer == 'Off') {
                                            duration = null;
                                          } else if (timer == '15 min') {
                                            duration = const Duration(minutes: 15);
                                          } else if (timer == '30 min') {
                                            duration = const Duration(minutes: 30);
                                          } else if (timer == '45 min') {
                                            duration = const Duration(minutes: 45);
                                          } else if (timer == '60 min') {
                                            duration = const Duration(minutes: 60);
                                          } else if (timer == 'End of Current Track') {
                                            endOfTrack = true;
                                          }

                                          context.read<NowPlayingBloc>().add(
                                                SetSleepTimerEvent(
                                                  duration: duration,
                                                  timerText: timer,
                                                  endOfTrack: endOfTrack,
                                                ),
                                              );
                                        },
                                      );
                                    },
                                    onLyricsPressed: () {
                                      NowPlayingLyricsSheet.show(
                                        context,
                                        track: activeTrack,
                                        title: title,
                                        artist: artist,
                                      );
                                    },
                                  ),
                                  SizedBox(height: 12.h),
                                ],
                              ),
                            ),
                          ),

                          // Bottom Up Next Queue Hint Bar
                          NowPlayingUpNextHint(
                            queueCount: homeState.audioTracks.isNotEmpty
                                ? homeState.audioTracks.length
                                : 14,
                            onTap: () {
                              NowPlayingQueueSheet.show(context);
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildTopBar(
    BuildContext context,
    AppThemeColors appColors, {
    required String title,
    required String artist,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: Icon(
              Icons.keyboard_arrow_down_rounded,
              color: appColors.textPrimary,
              size: 28.sp,
            ),
            onPressed: () {
              if (context.canPop()) {
                context.pop();
              } else {
                context.go(AppRoutes.home);
              }
            },
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                context.l10n.nowPlayingTitle,
                style: TextStyle(
                  color: appColors.primaryGold,
                  fontSize: 11.sp,
                  fontWeight: AppFontWeight.extraBold,
                  letterSpacing: 1.2,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                context.l10n.playingFrom('Recently'),
                style: TextStyle(
                  color: appColors.textSecondary,
                  fontSize: 12.sp,
                  fontWeight: AppFontWeight.medium,
                ),
              ),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: Icon(
                  Icons.playlist_play_rounded,
                  color: appColors.textPrimary,
                  size: 26.sp,
                ),
                onPressed: () {
                  NowPlayingQueueSheet.show(context);
                },
              ),
              IconButton(
                icon: Icon(
                  Icons.more_vert_rounded,
                  color: appColors.textPrimary,
                  size: 22.sp,
                ),
                onPressed: () {
                  NowPlayingOptionsSheet.show(
                    context,
                    title: title,
                    artist: artist,
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
