import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/helpers/helpers.dart';
import 'package:maxler_player/core/database/api/database_repository.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/theme/system/app_system_bar_style.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/home/domain/usecase/get_audio_tracks_use_case.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/features/main/widgets/main_mini_player.dart';
import 'package:maxler_player/features/most_played/bloc/most_played_bloc.dart';
import 'package:maxler_player/features/most_played/bloc/most_played_event.dart';
import 'package:maxler_player/features/most_played/bloc/most_played_state.dart';
import 'package:maxler_player/features/music/widgets/music_track_card.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class MostPlayedScreen extends StatelessWidget {
  const MostPlayedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.l10n;

    return BlocProvider(
      create: (context) => serviceLocator.isRegistered<MostPlayedBloc>()
          ? (serviceLocator<MostPlayedBloc>()..add(const LoadMostPlayedEvent()))
          : MostPlayedBloc(
              serviceLocator<DatabaseRepository>(),
              serviceLocator<GetAudioTracksUseCase>(),
            )..add(const LoadMostPlayedEvent()),
      child: BlocBuilder<MostPlayedBloc, MostPlayedState>(
        builder: (context, state) {
          final bloc = context.read<MostPlayedBloc>();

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
                l10n.mostPlayed,
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: AppFontWeight.bold,
                ),
              ),
              centerTitle: true,
              actions: [
                if (state.mostPlayedTracks.isNotEmpty)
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
                          l10n.tracksCount(state.mostPlayedTracks.length.toString()),
                          style: TextStyle(
                            color: appColors.primaryGold,
                            fontSize: 11.sp,
                            fontWeight: AppFontWeight.bold,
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
                      // Header Card with Fire Badge & Action Buttons
                      _buildHeaderCard(context, appColors, state, l10n),

                      // Search Input Field
                      if (state.mostPlayedTracks.isNotEmpty)
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
                          child: TextField(
                            onChanged: (query) {
                              bloc.add(SearchMostPlayedEvent(query: query));
                            },
                            cursorColor: appColors.primaryGold,
                            style: TextStyle(
                              color: appColors.textPrimary,
                              fontSize: 14.sp,
                            ),
                            decoration: InputDecoration(
                              hintText: l10n.searchMostPlayedHint,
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

                      verticalSpacing(8),

                      // List of Ranked Most Played Tracks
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
                                    separatorBuilder: (context, index) => verticalSpacing(8),
                                    itemBuilder: (context, index) {
                                      final track = state.filteredTracks[index];
                                      final isActive = activeTrack?.id == track.id;
                                      final playCount = state.playCounts[track.id] ?? 1;

                                      return _buildRankedTrackTile(
                                        context: context,
                                        appColors: appColors,
                                        rank: index + 1,
                                        track: track,
                                        playCount: playCount,
                                        isActive: isActive,
                                        isPlaying: isActive && homeState.isAudioPlaying,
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

  Widget _buildHeaderCard(BuildContext context, AppThemeColors appColors, MostPlayedState state, dynamic l10n) {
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
                    color: const Color(0xFFFF6B00).withValues(alpha: 0.5),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFF6B00).withValues(alpha: 0.25),
                      blurRadius: 14,
                    ),
                  ],
                ),
                child: Icon(
                  Icons.local_fire_department_rounded,
                  color: const Color(0xFFFF6B00),
                  size: 26.sp,
                ),
              ),
              horizontalSpacing(14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.heavyRotationCrate,
                      style: TextStyle(
                        color: appColors.textPrimary,
                        fontSize: 16.sp,
                        fontWeight: AppFontWeight.extraBold,
                      ),
                    ),
                    verticalSpacing(2),
                    Text(
                      l10n.heavyRotationSub,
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
          if (state.mostPlayedTracks.isNotEmpty) ...[
            verticalSpacing(16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      final shuffled = List<LocalAudioTrack>.from(state.mostPlayedTracks)..shuffle();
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
                        fontWeight: AppFontWeight.bold,
                      ),
                    ),
                  ),
                ),
                horizontalSpacing(12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      if (state.mostPlayedTracks.isNotEmpty) {
                        context.read<HomeBloc>().add(
                              HomeEvent.playTrack(track: state.mostPlayedTracks.first),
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
                      l10n.playNumberOne,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: AppFontWeight.bold,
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

  Widget _buildRankedTrackTile({
    required BuildContext context,
    required AppThemeColors appColors,
    required int rank,
    required LocalAudioTrack track,
    required int playCount,
    required bool isActive,
    required bool isPlaying,
  }) {
    final isTop3 = rank <= 3;
    final rankColor = rank == 1
        ? appColors.primaryGold
        : rank == 2
            ? const Color(0xFFC0C0C0)
            : rank == 3
                ? const Color(0xFFCD7F32)
                : appColors.textSecondary;

    return Row(
      children: [
        // Rank Badge Number
        Container(
          width: 32.w,
          alignment: Alignment.center,
          child: Text(
            '#$rank',
            style: TextStyle(
              color: rankColor,
              fontSize: 13.sp,
              fontWeight: isTop3 ? AppFontWeight.extraBold : AppFontWeight.semiBold,
            ),
          ),
        ),
        horizontalSpacing(6),
        // Track Card with playCount integrated cleanly in subtitle row
        Expanded(
          child: MusicTrackCard(
            appColors: appColors,
            track: track,
            isActive: isActive,
            isPlaying: isPlaying,
            playCount: playCount,
            onTap: () {
              context.read<HomeBloc>().add(
                    HomeEvent.playTrack(track: track),
                  );
            },
          ),
        ),
      ],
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
              isSearch ? Icons.search_off_rounded : Icons.local_fire_department_outlined,
              color: appColors.primaryGold.withValues(alpha: 0.7),
              size: 32.sp,
            ),
          ),
          verticalSpacing(16),
          Text(
            isSearch ? l10n.noSongsFound : l10n.noPlayHistoryYet,
            style: TextStyle(
              color: appColors.textPrimary,
              fontSize: 16.sp,
              fontWeight: AppFontWeight.bold,
            ),
          ),
          verticalSpacing(8),
          Text(
            isSearch ? l10n.searchFavoritesEmptySub : l10n.heavyRotationEmptyDesc,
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
