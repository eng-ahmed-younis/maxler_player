import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';

class MusicScreen extends StatefulWidget {
  final VoidCallback? onPlayTrack;

  const MusicScreen({super.key, this.onPlayTrack});

  @override
  State<MusicScreen> createState() => _MusicScreenState();
}

class _MusicScreenState extends State<MusicScreen>
    with AutomaticKeepAliveClientMixin {
  int _selectedFilterIndex = 0;

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final appColors = context.appColors;

    final filters = [
      context.l10n.seeAll,
      context.l10n.hiResFlacs,
      context.l10n.heavyRotation,
      context.l10n.favorites,
    ];

    return BlocBuilder<HomeBloc, HomeState>(
      buildWhen: (previous, current) =>
          previous.audioTracks != current.audioTracks ||
          previous.audioCount != current.audioCount,
      builder: (context, state) {
        final tracks = state.audioTracks;

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Filter Chips Row
              SizedBox(
                height: 40.h,
                child: ListView.separated(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  scrollDirection: Axis.horizontal,
                  itemCount: filters.length,
                  separatorBuilder: (context, index) => SizedBox(width: 8.w),
                  itemBuilder: (context, index) {
                    final isSelected = index == _selectedFilterIndex;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedFilterIndex = index;
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 14.w,
                          vertical: 8.h,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? appColors.primaryGold.withValues(alpha: 0.2)
                              : appColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(20.r),
                          border: Border.all(
                            color: isSelected
                                ? appColors.primaryGold
                                : appColors.outline.withValues(alpha: 0.15),
                            width: 1,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            filters[index],
                            style: TextStyle(
                              color: isSelected
                                  ? appColors.primaryGold
                                  : appColors.textSecondary,
                              fontSize: 12.sp,
                              fontWeight:
                                  isSelected ? FontWeight.w700 : FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 16.h),

              // Header Bar (Tracks Count & Shuffle All)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      context.l10n.tracksCount(
                        tracks.isNotEmpty
                            ? tracks.length.toString()
                            : state.audioCount.toString(),
                      ),
                      style: TextStyle(
                        color: appColors.textPrimary,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        if (tracks.isNotEmpty) {
                          context.read<HomeBloc>().add(HomeEvent.playTrack(
                                track: tracks.first,
                              ));
                        } else {
                          widget.onPlayTrack?.call();
                        }
                      },
                      child: Row(
                        children: [
                          Icon(
                            Icons.shuffle_rounded,
                            color: appColors.primaryGold,
                            size: 18.sp,
                          ),
                          SizedBox(width: 6.w),
                          Text(
                            context.l10n.shuffleMusic,
                            style: TextStyle(
                              color: appColors.primaryGold,
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12.h),

              // Track List
              if (tracks.isEmpty)
                Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
                  child: Center(
                    child: Text(
                      context.l10n.selectTrackOrScan,
                      style: TextStyle(
                        color: appColors.textSecondary,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                )
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  itemCount: tracks.length,
                  separatorBuilder: (context, index) => SizedBox(height: 10.h),
                  itemBuilder: (context, index) {
                    final track = tracks[index];
                    return _buildRealTrackCard(context, appColors, track);
                  },
                ),
              SizedBox(height: 24.h),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRealTrackCard(
    BuildContext context,
    AppThemeColors appColors,
    LocalAudioTrack track,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: appColors.outline.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(14.r),
        child: InkWell(
          onTap: () {
            context.read<HomeBloc>().add(HomeEvent.playTrack(track: track));
          },
          borderRadius: BorderRadius.circular(14.r),
          child: Row(
            children: [
              // Album Art Box
              Container(
                width: 46.r,
                height: 46.r,
                decoration: BoxDecoration(
                  color: appColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(
                    color: appColors.primaryGold.withValues(alpha: 0.25),
                    width: 1,
                  ),
                ),
                child: Center(
                  child: Icon(
                    Icons.music_note_rounded,
                    color: appColors.primaryGold,
                    size: 22.sp,
                  ),
                ),
              ),
              SizedBox(width: 12.w),

              // Title, Artist & Spec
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
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      '${track.artist} • ${track.album}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: appColors.textSecondary,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),

              // Format Tag Badge
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: appColors.primaryGold.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(6.r),
                  border: Border.all(
                    color: appColors.primaryGold.withValues(alpha: 0.3),
                    width: 0.8,
                  ),
                ),
                child: Text(
                  track.fileFormat.toUpperCase(),
                  style: TextStyle(
                    color: appColors.primaryGold,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              SizedBox(width: 10.w),

              Icon(
                Icons.more_vert_rounded,
                color: appColors.textSecondary,
                size: 20.sp,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
