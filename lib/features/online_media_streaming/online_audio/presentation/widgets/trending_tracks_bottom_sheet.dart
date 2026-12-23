import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/database/usecase/is_favorite_use_case.dart';
import 'package:maxler_player/core/database/usecase/toggle_favorite_use_case.dart';
import 'package:maxler_player/core/service/audio/api/audio_player_service.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/model/online_track.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/bloc/online_music_bloc.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/bloc/online_music_event.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/bloc/online_music_state.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/widgets/online_track_player_sheet.dart';

class TrendingTracksBottomSheet extends StatelessWidget {
  const TrendingTracksBottomSheet({super.key});

  static Future<void> show(BuildContext context) {
    final bloc = context.read<OnlineMusicBloc>();
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => BlocProvider.value(
        value: bloc,
        child: const TrendingTracksBottomSheet(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return DraggableScrollableSheet(
      initialChildSize: 0.75,
      minChildSize: 0.4,
      maxChildSize: 0.92,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: appColors.surfaceContainerLow,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
            border: Border.all(
              color: appColors.primaryGold.withValues(alpha: 0.35),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.5),
                blurRadius: 30,
                spreadRadius: 4,
              ),
            ],
          ),
          child: Column(
            children: [
              // Handle bar
              SizedBox(height: 12.h),
              Container(
                width: 44.w,
                height: 4.5.h,
                decoration: BoxDecoration(
                  color: appColors.outline.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(3.r),
                ),
              ),
              SizedBox(height: 16.h),

              // Title Header
              BlocBuilder<OnlineMusicBloc, OnlineMusicState>(
                builder: (context, state) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.local_fire_department_rounded,
                              color: appColors.primaryGold,
                              size: 24.sp,
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              context.currentLocalizations.allTrendingSongs,
                              style: TextStyle(
                                color: appColors.textPrimary,
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10.w, vertical: 4.h),
                          decoration: BoxDecoration(
                            color:
                                appColors.primaryGold.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(
                              color:
                                  appColors.primaryGold.withValues(alpha: 0.3),
                            ),
                          ),
                          child: Text(
                            context.currentLocalizations.tracksCount(state.tracks.length.toString()),
                            style: TextStyle(
                              color: appColors.primaryGold,
                              fontSize: 11.5.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              SizedBox(height: 12.h),
              Divider(
                color: appColors.outline.withValues(alpha: 0.15),
                height: 1,
              ),

              // Tracks List with NotificationListener for Pagination
              Expanded(
                child: BlocBuilder<OnlineMusicBloc, OnlineMusicState>(
                  builder: (context, state) {
                    if (state.tracks.isEmpty &&
                        state.status == OnlineMusicStatus.loading) {
                      return Center(
                        child: CircularProgressIndicator(
                            color: appColors.primaryGold),
                      );
                    }

                    if (state.tracks.isEmpty) {
                      return Center(
                        child: Text(
                          context.currentLocalizations.noTrendingSongsAvailable,
                          style: TextStyle(
                            color: appColors.textSecondary,
                            fontSize: 14.sp,
                          ),
                        ),
                      );
                    }

                    final itemCount =
                        state.tracks.length + (state.isFetchingMore ? 1 : 0);

                    return NotificationListener<ScrollNotification>(
                      onNotification: (ScrollNotification scrollInfo) {
                        if (scrollInfo.metrics.pixels >=
                            scrollInfo.metrics.maxScrollExtent - 200) {
                          context
                              .read<OnlineMusicBloc>()
                              .add(const FetchMoreOnlineTracks());
                        }
                        return false;
                      },
                      child: ListView.builder(
                        controller: scrollController,
                        padding: EdgeInsets.symmetric(
                            horizontal: 16.w, vertical: 12.h),
                        itemCount: itemCount,
                        itemBuilder: (context, index) {
                          if (index == state.tracks.length) {
                            return Padding(
                              padding: EdgeInsets.symmetric(vertical: 16.h),
                              child: Center(
                                child: CircularProgressIndicator(
                                  color: appColors.primaryGold,
                                  strokeWidth: 2.5,
                                ),
                              ),
                            );
                          }

                          final track = state.tracks[index];
                          final isPlaying =
                              state.activePlayingTrackId == track.id;
                          return _TrendingSheetTrackCard(
                            track: track,
                            isPlaying: isPlaying,
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _TrendingSheetTrackCard extends StatefulWidget {
  final OnlineTrack track;
  final bool isPlaying;

  const _TrendingSheetTrackCard({
    required this.track,
    required this.isPlaying,
  });

  @override
  State<_TrendingSheetTrackCard> createState() =>
      _TrendingSheetTrackCardState();
}

class _TrendingSheetTrackCardState extends State<_TrendingSheetTrackCard> {
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _checkFavorite();
  }

  Future<void> _checkFavorite() async {
    try {
      final isFav = await serviceLocator<IsFavoriteUseCase>()
          .execute(widget.track.id);
      if (mounted) {
        setState(() {
          _isFavorite = isFav;
        });
      }
    } catch (_) {}
  }

  Future<void> _toggleFavorite() async {
    try {
      final toggleUseCase = serviceLocator<ToggleFavoriteUseCase>();
      await toggleUseCase.execute(
        songId: widget.track.id,
        title: widget.track.title,
        artist: widget.track.artistName,
        album: 'Online Streaming',
        path: widget.track.streamUrl,
        durationMs: widget.track.durationMs,
        albumArtUri: widget.track.artworkUrl,
      );
      setState(() {
        _isFavorite = !_isFavorite;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              _isFavorite
                  ? context.currentLocalizations.addedToFavoritesMsg(widget.track.title)
                  : context.currentLocalizations.removedFromFavoritesMsg(widget.track.title),
            ),
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } catch (_) {}
  }

  void _handleCardTap(BuildContext context) {
    final audioPlayerService = serviceLocator<AudioPlayerService>();
    if (widget.isPlaying && audioPlayerService.isPlaying) {
      audioPlayerService.pause();
    } else {
      context.read<OnlineMusicBloc>().add(PlayOnlineTrack(widget.track.id));
      OnlineTrackPlayerSheet.show(context, widget.track);
    }
  }

  static String _formatDuration(int ms) {
    final duration = Duration(milliseconds: ms);
    final minutes =
        duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds =
        duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final track = widget.track;
    final isPlaying = widget.isPlaying;

    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      decoration: BoxDecoration(
        color: isPlaying
            ? appColors.primaryGold.withValues(alpha: 0.08)
            : appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(
          color: isPlaying
              ? appColors.primaryGold.withValues(alpha: 0.6)
              : appColors.outline.withValues(alpha: 0.12),
          width: isPlaying ? 1.5 : 1,
        ),
      ),
      child: InkWell(
        onTap: () => _handleCardTap(context),
        borderRadius: BorderRadius.circular(18.r),
        child: Padding(
          padding: EdgeInsets.all(10.r),
          child: Row(
            children: [
              Container(
                width: 48.r,
                height: 48.r,
                decoration: BoxDecoration(
                  color: appColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: isPlaying
                        ? appColors.primaryGold.withValues(alpha: 0.5)
                        : appColors.outline.withValues(alpha: 0.15),
                  ),
                  image: track.artworkUrl != null
                      ? DecorationImage(
                          image: NetworkImage(track.artworkUrl!),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: Center(
                  child: Icon(
                    isPlaying
                        ? Icons.pause_rounded
                        : Icons.play_arrow_rounded,
                    color: isPlaying
                        ? appColors.primaryGold
                        : Colors.white.withValues(alpha: 0.85),
                    size: 26.sp,
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      track.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: appColors.textPrimary,
                        fontSize: 14.5.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 3.h),
                    Text(
                      '${track.artistName} • ${_formatDuration(track.durationMs)}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: appColors.textSecondary,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              InkWell(
                onTap: _toggleFavorite,
                borderRadius: BorderRadius.circular(12.r),
                child: Container(
                  width: 36.r,
                  height: 36.r,
                  decoration: BoxDecoration(
                    color: appColors.surfaceContainer,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: _isFavorite
                          ? appColors.primaryGold
                          : appColors.outline.withValues(alpha: 0.15),
                    ),
                  ),
                  child: Icon(
                    _isFavorite
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    color: _isFavorite
                        ? appColors.primaryGold
                        : appColors.textSecondary,
                    size: 18.sp,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
