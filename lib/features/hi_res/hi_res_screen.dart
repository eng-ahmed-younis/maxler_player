import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/theme/system/app_system_bar_style.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/features/main/widgets/main_mini_player.dart';
import 'package:maxler_player/features/hi_res/bloc/hi_res_bloc.dart';
import 'package:maxler_player/features/hi_res/bloc/hi_res_event.dart';
import 'package:maxler_player/features/hi_res/bloc/hi_res_state.dart';
import 'package:maxler_player/features/home/domain/usecase/get_audio_tracks_use_case.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/features/music/widgets/music_track_card.dart';

class HiResScreen extends StatelessWidget {
  const HiResScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.currentLocalizations;

    return BlocProvider(
      create: (context) => serviceLocator.isRegistered<HiResBloc>()
          ? (serviceLocator<HiResBloc>()..add(const LoadHiResEvent()))
          : HiResBloc(
              serviceLocator<GetAudioTracksUseCase>(),
            )..add(const LoadHiResEvent()),
      child: BlocBuilder<HiResBloc, HiResState>(
        builder: (context, state) {
          final bloc = context.read<HiResBloc>();

          return AnnotatedRegion<SystemUiOverlayStyle>(
            value: AppSystemBarStyle.styleFor(context),
            child: Scaffold(
            backgroundColor: appColors.background,
            appBar: AppBar(
              backgroundColor: appColors.background,
              elevation: 0,
              scrolledUnderElevation: 0,
              leading: IconButton(
                icon: Icon(
                  Directionality.of(context) == TextDirection.rtl
                      ? Icons.arrow_forward_ios_rounded
                      : Icons.arrow_back_ios_new_rounded,
                  color: appColors.textPrimary,
                  size: 20.sp,
                ),
                onPressed: () => context.pop(),
              ),
              title: Text(
                l10n.hiResLossless,
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              centerTitle: true,
              actions: [
                if (state.hiResTracks.isNotEmpty)
                  Padding(
                    padding: EdgeInsets.only(right: 16.w),
                    child: Center(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                        decoration: BoxDecoration(
                          color: appColors.primaryGold.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: appColors.primaryGold.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Text(
                          state.totalSizeFormatted,
                          style: TextStyle(
                            color: appColors.primaryGold,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            body: state.isLoading
                ? Center(
                    child: CircularProgressIndicator(color: appColors.primaryGold),
                  )
                : Column(
                    children: [
                      // Header Banner
                      _buildHeaderCard(context, appColors, state, l10n),

                      // Codec Filter Chips Row
                      if (state.hiResTracks.isNotEmpty)
                        _buildCodecFilterRow(appColors, state, bloc, l10n),

                      // Search Input Field
                      if (state.hiResTracks.isNotEmpty)
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
                          child: TextField(
                            onChanged: (query) {
                              bloc.add(SearchHiResEvent(query: query));
                            },
                            cursorColor: appColors.primaryGold,
                            style: TextStyle(
                              color: appColors.textPrimary,
                              fontSize: 14.sp,
                            ),
                            decoration: InputDecoration(
                              hintText: l10n.searchHiResHint,
                              hintStyle: TextStyle(
                                color: appColors.textSecondary,
                                fontSize: 13.sp,
                              ),
                              prefixIcon: Icon(
                                Icons.search_rounded,
                                color: appColors.primaryGold,
                                size: 20.sp,
                              ),
                              filled: true,
                              fillColor: appColors.surfaceContainerLow,
                              contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14.r),
                                borderSide: BorderSide(
                                  color: appColors.outline.withValues(alpha: 0.15),
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14.r),
                                borderSide: BorderSide(
                                  color: appColors.outline.withValues(alpha: 0.15),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14.r),
                                borderSide: BorderSide(
                                  color: appColors.primaryGold,
                                ),
                              ),
                            ),
                          ),
                        ),

                      SizedBox(height: 8.h),

                      // List of Hi-Res Tracks
                      Expanded(
                        child: state.filteredTracks.isEmpty
                            ? _buildEmptyState(context, appColors, state.searchQuery.isNotEmpty, l10n)
                            : BlocBuilder<HomeBloc, HomeState>(
                                builder: (context, homeState) {
                                  final activeTrack = homeState.activePlayingTrack;

                                  return ListView.separated(
                                    padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
                                    physics: const BouncingScrollPhysics(),
                                    itemCount: state.filteredTracks.length,
                                    separatorBuilder: (context, index) => SizedBox(height: 8.h),
                                    itemBuilder: (context, index) {
                                      final track = state.filteredTracks[index];
                                      final isActive = activeTrack?.id == track.id;

                                      return MusicTrackCard(
                                        appColors: appColors,
                                        track: track,
                                        isActive: isActive,
                                        isPlaying: isActive && homeState.isAudioPlaying,
                                        onTap: () {
                                          context.read<HomeBloc>().add(
                                                HomeEvent.playTrack(track: track),
                                              );
                                        },
                                      );
                                    },
                                  );
                                },
                              ),
                      ),
                    ],
                  ),
            bottomNavigationBar: BlocBuilder<HomeBloc, HomeState>(
              buildWhen: (previous, current) =>
                  previous.activePlayingTrack != current.activePlayingTrack ||
                  previous.isAudioPlaying != current.isAudioPlaying,
              builder: (context, homeState) {
                final activeTrack = homeState.activePlayingTrack;
                if (activeTrack == null) return const SizedBox.shrink();

                return MainMiniPlayer(
                  hasActiveTrack: true,
                  isPlaying: homeState.isAudioPlaying,
                  title: activeTrack.title,
                  artist: activeTrack.artist,
                  format: activeTrack.fileFormat.toUpperCase(),
                  audioSpec: activeTrack.formattedAudioSpec,
                  onTap: () {
                    context.push(AppRoutes.player);
                  },
                  onPlayPausePressed: () {
                    context.read<HomeBloc>().add(const HomeEvent.togglePlayPause());
                  },
                );
              },
            ),
          ),
        );
      },
      ),
    );
  }

  Widget _buildHeaderCard(BuildContext context, AppThemeColors appColors, HiResState state, dynamic l10n) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
      padding: EdgeInsets.all(18.r),
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: appColors.outline.withValues(alpha: 0.12),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 48.r,
                height: 48.r,
                decoration: BoxDecoration(
                  color: appColors.surfaceContainer,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: appColors.primaryGold.withValues(alpha: 0.4),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: appColors.primaryGold.withValues(alpha: 0.25),
                      blurRadius: 14,
                    ),
                  ],
                ),
                child: Icon(
                  Icons.graphic_eq_rounded,
                  color: appColors.primaryGold,
                  size: 26.sp,
                ),
              ),
              SizedBox(width: 14.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.hiResLosslessVault,
                      style: TextStyle(
                        color: appColors.textPrimary,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      l10n.hiResLosslessSub,
                      style: TextStyle(
                        color: appColors.textSecondary,
                        fontSize: 11.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (state.hiResTracks.isNotEmpty) ...[
            SizedBox(height: 16.h),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      final shuffled = List<LocalAudioTrack>.from(state.hiResTracks)..shuffle();
                      if (shuffled.isNotEmpty) {
                        context.read<HomeBloc>().add(
                              HomeEvent.playTrack(track: shuffled.first),
                            );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: appColors.primaryGold,
                      foregroundColor: Colors.black,
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      elevation: 0,
                    ),
                    icon: Icon(Icons.shuffle_rounded, size: 18.sp),
                    label: Text(
                      l10n.shuffleMusic,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      if (state.hiResTracks.isNotEmpty) {
                        context.read<HomeBloc>().add(
                              HomeEvent.playTrack(track: state.hiResTracks.first),
                            );
                      }
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: appColors.primaryGold,
                      side: BorderSide(
                        color: appColors.primaryGold.withValues(alpha: 0.4),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    icon: Icon(Icons.play_arrow_rounded, size: 20.sp),
                    label: Text(
                      l10n.playTrack,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCodecFilterRow(AppThemeColors appColors, HiResState state, HiResBloc bloc, dynamic l10n) {
    final codecs = [
      {'id': 'all', 'label': l10n.codecAllLossless},
      {'id': 'flac', 'label': 'FLAC'},
      {'id': 'dsd', 'label': 'DSD'},
      {'id': 'alac', 'label': 'ALAC'},
      {'id': 'wav', 'label': 'WAV'},
    ];

    return SizedBox(
      height: 38.h,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        scrollDirection: Axis.horizontal,
        itemCount: codecs.length,
        separatorBuilder: (context, index) => SizedBox(width: 8.w),
        itemBuilder: (context, index) {
          final c = codecs[index];
          final isSelected = state.selectedCodec == c['id'];

          return InkWell(
            onTap: () {
              bloc.add(FilterByCodecEvent(codec: c['id']!));
            },
            borderRadius: BorderRadius.circular(20.r),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: isSelected
                    ? appColors.primaryGold.withValues(alpha: 0.18)
                    : appColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(
                  color: isSelected
                      ? appColors.primaryGold
                      : appColors.outline.withValues(alpha: 0.15),
                  width: isSelected ? 1.5 : 1,
                ),
              ),
              child: Center(
                child: Text(
                  c['label']!,
                  style: TextStyle(
                    color: isSelected ? appColors.primaryGold : appColors.textSecondary,
                    fontSize: 12.sp,
                    fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, AppThemeColors appColors, bool isSearch, dynamic l10n) {
    return Padding(
      padding: EdgeInsets.all(32.r),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 72.r,
            height: 72.r,
            decoration: BoxDecoration(
              color: appColors.surfaceContainerLow,
              shape: BoxShape.circle,
              border: Border.all(
                color: appColors.outline.withValues(alpha: 0.2),
              ),
            ),
            child: Icon(
              isSearch ? Icons.search_off_rounded : Icons.graphic_eq_rounded,
              color: appColors.primaryGold.withValues(alpha: 0.7),
              size: 32.sp,
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            isSearch ? l10n.noSongsFound : l10n.noHiResTracks,
            style: TextStyle(
              color: appColors.textPrimary,
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            isSearch ? l10n.searchFavoritesEmptySub : l10n.hiResEmptyDesc,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: appColors.textSecondary,
              fontSize: 12.sp,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
