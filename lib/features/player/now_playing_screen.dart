import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/service/audio/api/audio_player_service.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/theme/system/app_system_bar_style.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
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

class NowPlayingScreen extends StatefulWidget {
  const NowPlayingScreen({super.key});

  @override
  State<NowPlayingScreen> createState() => _NowPlayingScreenState();
}

class _NowPlayingScreenState extends State<NowPlayingScreen> {
  bool _isShuffle = false;
  bool _isRepeat = false;
  bool _isFavorite = false;
  String _sleepTimerText = '30 min';

  void _showSnackBar(String message) {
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

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppSystemBarStyle.dark,
      child: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          final activeTrack = state.activePlayingTrack;
          final isPlaying = state.isAudioPlaying;

          final title = activeTrack?.title ?? 'Aura Nova';
          final artist = activeTrack?.artist ?? 'Aura Nova';
          final album = activeTrack?.album ?? 'Maxler High-Res Studio';
          final formatSpec = activeTrack != null
              ? '${activeTrack.fileFormat.toUpperCase()} ${activeTrack.formattedAudioSpec}'
              : 'FLAC 96KHZ/24-BIT';

          return Scaffold(
            backgroundColor: appColors.surface,
            body: SafeArea(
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
                            formatSpec: formatSpec,
                            isPlaying: isPlaying,
                          ),
                          SizedBox(height: 16.h),

                          // Track Metadata Info & Favorite Button
                          NowPlayingTrackInfo(
                            title: title,
                            artist: artist,
                            album: album,
                            badgeText: context.l10n.losslessBadge,
                            isFavorite: _isFavorite,
                            onFavoriteToggle: () {
                              setState(() {
                                _isFavorite = !_isFavorite;
                              });
                              _showSnackBar(
                                _isFavorite
                                    ? 'Added to Favorites'
                                    : 'Removed from Favorites',
                              );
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

                          // Playback Controls Row (Shuffle, Previous, Play/Pause, Next, Repeat)
                          NowPlayingControls(
                            isPlaying: isPlaying,
                            isShuffle: _isShuffle,
                            isRepeat: _isRepeat,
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
                              setState(() {
                                _isShuffle = !_isShuffle;
                              });
                              _showSnackBar(
                                _isShuffle ? 'Shuffle On' : 'Shuffle Off',
                              );
                            },
                            onRepeatToggle: () {
                              setState(() {
                                _isRepeat = !_isRepeat;
                              });
                              _showSnackBar(
                                _isRepeat ? 'Repeat All' : 'Repeat Off',
                              );
                            },
                          ),
                          SizedBox(height: 12.h),

                          // Quick Action Pills
                          NowPlayingQuickPills(
                            eqPreset: context.l10n.eqPreset,
                            sleepTimerText: _sleepTimerText,
                            onEqPressed: () {
                              NowPlayingEqSheet.show(context);
                            },
                            onTimerPressed: () {
                              NowPlayingTimerSheet.show(
                                context,
                                onTimerSelected: (timer) {
                                  setState(() {
                                    _sleepTimerText = timer;
                                  });
                                  _showSnackBar('Sleep Timer set to: $timer');
                                },
                              );
                            },
                            onLyricsPressed: () {
                              NowPlayingLyricsSheet.show(
                                context,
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
                    queueCount: state.audioTracks.isNotEmpty
                        ? state.audioTracks.length
                        : 14,
                    onTap: () {
                      NowPlayingQueueSheet.show(context);
                    },
                  ),
                ],
              ),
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
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                context.l10n.playingFrom('Recently'),
                style: TextStyle(
                  color: appColors.textSecondary,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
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
