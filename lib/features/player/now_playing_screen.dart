import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:just_audio/just_audio.dart';
import 'package:on_audio_query/on_audio_query.dart';
import 'package:maxler_player/core/database/usecase/is_favorite_use_case.dart';
import 'package:maxler_player/core/database/usecase/toggle_favorite_use_case.dart';
import 'package:maxler_player/core/service/audio/api/audio_player_service.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/theme/system/app_system_bar_style.dart';
import 'package:maxler_player/core/utils/default_values.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/features/player/widgets/now_playing_album_card.dart';
import 'package:maxler_player/features/player/widgets/now_playing_controls.dart';
import 'package:maxler_player/features/player/widgets/now_playing_lyrics_sheet.dart';
import 'package:maxler_player/features/player/widgets/now_playing_options_sheet.dart';
import 'package:maxler_player/features/player/widgets/now_playing_progress_bar.dart';
import 'package:maxler_player/features/player/widgets/now_playing_quick_pills.dart';
import 'package:maxler_player/features/player/widgets/now_playing_speed_sheet.dart';
import 'package:maxler_player/features/player/widgets/now_playing_queue_sheet.dart';
import 'package:maxler_player/features/player/widgets/now_playing_timer_sheet.dart';
import 'package:maxler_player/features/player/widgets/now_playing_track_info.dart';
import 'package:maxler_player/features/player/widgets/now_playing_up_next_hint.dart';
import 'package:maxler_player/features/player/widgets/now_playing_volume_bar.dart';

class NowPlayingScreen extends StatefulWidget {
  const NowPlayingScreen({super.key, this.onClose});

  final VoidCallback? onClose;

  @override
  State<NowPlayingScreen> createState() => _NowPlayingScreenState();
}

class _NowPlayingScreenState extends State<NowPlayingScreen> {
  bool _isFavorite = false;
  String? _lastCheckedSongId;

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }

  Future<void> _checkFavorite(String? songId) async {
    if (songId == null || songId == _lastCheckedSongId) return;
    _lastCheckedSongId = songId;
    try {
      final isFav = await serviceLocator<IsFavoriteUseCase>().execute(songId);
      if (mounted) {
        setState(() {
          _isFavorite = isFav;
        });
      }
    } catch (_) {}
  }

  Future<void> _chooseSleepTimer(AudioPlayerService audio) async {
    final selected = audio.sleepTimerEndsWithTrack
        ? SleepTimerOption.endOfTrack
        : SleepTimerOption.values
              .where((option) => option != SleepTimerOption.endOfTrack)
              .where((option) => option.duration == audio.remainingSleepTime)
              .firstOrNull;
    final choice = await NowPlayingTimerSheet.show(context, selected: selected);
    if (!mounted || choice == null) return;
    audio.setSleepTimer(
      choice.duration,
      endOfTrack: choice == SleepTimerOption.endOfTrack,
    );
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final audioPlayerService = serviceLocator<AudioPlayerService>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppSystemBarStyle.styleFor(context),
      child: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          final isShuffle = audioPlayerService.isShuffleModeEnabled;
          final isRepeat = audioPlayerService.loopMode == LoopMode.one;
          final activeTrack = state.activePlayingTrack;
          if (activeTrack != null) {
            _checkFavorite(activeTrack.id.toString());
          }
          final isPlaying = state.isAudioPlaying;

          final defaultTrack = DefaultValues.getDefaultQuranTrack(context);
          final title =
              activeTrack?.displayTitle(context) ??
              defaultTrack.displayTitle(context);
          final artist =
              activeTrack?.displayArtist(context) ??
              defaultTrack.displayArtist(context);
          final album =
              activeTrack?.displayAlbum(context) ??
              defaultTrack.displayAlbum(context);
          final displayedTrack = activeTrack ?? defaultTrack;
          final formatSpec = displayedTrack.formatWithAudioSpec;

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
                                appColors.gradientStart.withValues(alpha: 0.72),
                                appColors.surface.withValues(alpha: 0.86),
                                appColors.background.withValues(alpha: 0.97),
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
                              SizedBox(height: 16.h),

                              // Track Metadata Info & Favorite Button
                              NowPlayingTrackInfo(
                                title: title,
                                artist: artist,
                                album: album,
                                badgeText: displayedTrack.hasLosslessFormat
                                    ? context.currentLocalizations.losslessBadge
                                    : '',
                                isFavorite: _isFavorite,
                                onFavoriteToggle: () async {
                                  if (activeTrack != null) {
                                    try {
                                      await serviceLocator<
                                            ToggleFavoriteUseCase
                                          >()
                                          .execute(
                                            songId: activeTrack.id.toString(),
                                            title: activeTrack.title,
                                            artist: activeTrack.artist,
                                            album: activeTrack.album,
                                            path: activeTrack.path,
                                            durationMs: activeTrack.durationMs,
                                            albumArtUri:
                                                activeTrack.albumArtUri,
                                          );
                                      final isFav =
                                          await serviceLocator<
                                                IsFavoriteUseCase
                                              >()
                                              .execute(
                                                activeTrack.id.toString(),
                                              );
                                      setState(() {
                                        _isFavorite = isFav;
                                      });
                                      _showSnackBar(
                                        _isFavorite
                                            ? 'Added to Favorites'
                                            : 'Removed from Favorites',
                                      );
                                    } catch (e) {
                                      _showSnackBar(
                                        'Failed to update favorite',
                                      );
                                    }
                                  }
                                },
                              ),
                              SizedBox(height: 8.h),

                              // Real-time Progress Bar & Time Labels
                              StreamBuilder<Duration>(
                                stream: audioPlayerService.positionStream,
                                initialData: Duration.zero,
                                builder: (context, positionSnapshot) {
                                  return StreamBuilder<Duration?>(
                                    stream: audioPlayerService.durationStream,
                                    initialData: activeTrack != null
                                        ? Duration(
                                            milliseconds:
                                                activeTrack.durationMs,
                                          )
                                        : null,
                                    builder: (context, durationSnapshot) {
                                      final currentPosMs =
                                          (positionSnapshot
                                                      .data
                                                      ?.inMilliseconds ??
                                                  0)
                                              .toDouble();

                                      final totalDurationMs =
                                          (durationSnapshot
                                                      .data
                                                      ?.inMilliseconds ??
                                                  displayedTrack.durationMs)
                                              .toDouble();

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

                              // Playback Controls Row (Shuffle, Previous, Play/Pause, Next, Repeat)
                              NowPlayingControls(
                                isPlaying: isPlaying,
                                isShuffle: isShuffle,
                                isRepeat: isRepeat,
                                onPlayPausePressed: () {
                                  context.read<HomeBloc>().add(
                                    const HomeEvent.togglePlayPause(),
                                  );
                                },
                                onPreviousPressed: () {
                                  context.read<HomeBloc>().add(
                                    const HomeEvent.playPreviousTrack(),
                                  );
                                },
                                onNextPressed: () {
                                  context.read<HomeBloc>().add(
                                    const HomeEvent.playNextTrack(),
                                  );
                                },
                                onShuffleToggle: () async {
                                  await audioPlayerService
                                      .setShuffleModeEnabled(!isShuffle);
                                  if (!mounted) return;
                                  setState(() {});
                                  _showSnackBar(
                                    !isShuffle ? 'Shuffle On' : 'Shuffle Off',
                                  );
                                },
                                onRepeatToggle: () async {
                                  await audioPlayerService.setLoopMode(
                                    isRepeat ? LoopMode.off : LoopMode.one,
                                  );
                                  if (!mounted) return;
                                  setState(() {});
                                  _showSnackBar(
                                    !isRepeat
                                        ? 'Repeat Track On'
                                        : 'Repeat Off',
                                  );
                                },
                              ),
                              SizedBox(height: 12.h),

                              // Audio Volume Control Bar
                              StreamBuilder<double>(
                                stream: audioPlayerService.volumeStream,
                                initialData: state.volume,
                                builder: (context, volumeSnapshot) {
                                  final currentVol =
                                      volumeSnapshot.data ?? state.volume;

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

                              // Quick Action Pills
                              StreamBuilder<double>(
                                stream: audioPlayerService.speedStream,
                                initialData: audioPlayerService.speed,
                                builder: (context, speedSnapshot) {
                                  final currentSpeed =
                                      speedSnapshot.data ?? 1.0;
                                  final speedText =
                                      '${currentSpeed.toStringAsFixed(currentSpeed.truncateToDouble() == currentSpeed ? 1 : 2)}x';

                                  return StreamBuilder<Duration?>(
                                    stream: audioPlayerService.sleepTimerStream,
                                    initialData:
                                        audioPlayerService.remainingSleepTime,
                                    builder: (context, timer) {
                                      final l10n = context.currentLocalizations;
                                      final remaining = timer.data;
                                      final timerText =
                                          audioPlayerService
                                              .sleepTimerEndsWithTrack
                                          ? l10n.timerEndOfTrack
                                          : remaining == null
                                          ? l10n.playerSleepTimerLabel
                                          : l10n.sleepTimer(
                                              (remaining.inSeconds / 60)
                                                  .ceil()
                                                  .toString(),
                                            );

                                      return NowPlayingQuickPills(
                                        speedText: speedText,
                                        sleepTimerText: timerText,
                                        onSpeedPressed: () =>
                                            NowPlayingSpeedSheet.show(context),
                                        onTimerPressed: () => _chooseSleepTimer(
                                          audioPlayerService,
                                        ),
                                        onLyricsPressed: () =>
                                            NowPlayingLyricsSheet.show(
                                              context,
                                              track: activeTrack,
                                              title: title,
                                              artist: artist,
                                            ),
                                      );
                                    },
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
                        queueCount: audioPlayerService.queue.length,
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
            onPressed:
                widget.onClose ??
                () {
                  if (context.canPop()) {
                    context.pop();
                  } else {
                    context.go(AppRoutes.home);
                  }
                },
          ),
          Expanded(
            child: Text(
              context.currentLocalizations.nowPlayingHeader,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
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
    );
  }
}
