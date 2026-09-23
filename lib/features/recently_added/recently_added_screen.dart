import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/helpers/helpers.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/theme/system/app_system_bar_style.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/home/domain/usecase/get_audio_tracks_use_case.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/features/music/widgets/music_track_card.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/features/main/widgets/main_mini_player.dart';
import 'package:maxler_player/features/recently_added/bloc/recently_added_bloc.dart';
import 'package:maxler_player/features/recently_added/bloc/recently_added_event.dart';
import 'package:maxler_player/features/recently_added/bloc/recently_added_state.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class RecentlyAddedScreen extends StatelessWidget {
  const RecentlyAddedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.l10n;

    return BlocProvider(
      create: (context) => serviceLocator.isRegistered<RecentlyAddedBloc>()
          ? (serviceLocator<RecentlyAddedBloc>()..add(const LoadRecentlyAddedEvent()))
          : RecentlyAddedBloc(
              serviceLocator<GetAudioTracksUseCase>(),
            )..add(const LoadRecentlyAddedEvent()),
      child: BlocBuilder<RecentlyAddedBloc, RecentlyAddedState>(
        builder: (context, state) {
          final bloc = context.read<RecentlyAddedBloc>();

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
                l10n.recentlyAdded,
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: AppFontWeight.bold,
                ),
              ),
              centerTitle: true,
              actions: [
                if (state.recentTracks.isNotEmpty)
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
                          l10n.tracksCount(state.recentTracks.length.toString()),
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
                      // Header Card
                      _buildHeaderCard(context, appColors, state, l10n),

                      // Search Input Field
                      if (state.recentTracks.isNotEmpty)
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
                          child: TextField(
                            onChanged: (query) {
                              bloc.add(SearchRecentlyAddedEvent(query: query));
                            },
                            cursorColor: appColors.primaryGold,
                            style: TextStyle(
                              color: appColors.textPrimary,
                              fontSize: 14.sp,
                            ),
                            decoration: InputDecoration(
                              hintText: l10n.searchRecentlyAddedHint,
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

                      // List of Tracks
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

  Widget _buildHeaderCard(BuildContext context, AppThemeColors appColors, RecentlyAddedState state, dynamic l10n) {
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
                    color: appColors.primaryGold.withValues(alpha: 0.5),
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
                  Icons.bolt_rounded,
                  color: appColors.primaryGold,
                  size: 26.sp,
                ),
              ),
              horizontalSpacing(14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.recentlyAddedVault,
                      style: TextStyle(
                        color: appColors.textPrimary,
                        fontSize: 16.sp,
                        fontWeight: AppFontWeight.extraBold,
                      ),
                    ),
                    verticalSpacing(2),
                    Text(
                      l10n.recentlyAddedSub,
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
          if (state.recentTracks.isNotEmpty) ...[
            verticalSpacing(16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      final shuffled = List<LocalAudioTrack>.from(state.recentTracks)..shuffle();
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
                      if (state.recentTracks.isNotEmpty) {
                        context.read<HomeBloc>().add(
                              HomeEvent.playTrack(track: state.recentTracks.first),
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
                      l10n.playNewest,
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
              isSearch ? Icons.search_off_rounded : Icons.bolt_outlined,
              color: appColors.primaryGold.withValues(alpha: 0.7),
              size: 32.sp,
            ),
          ),
          verticalSpacing(16),
          Text(
            isSearch ? l10n.noSongsFound : l10n.noMediaIndexed,
            style: TextStyle(
              color: appColors.textPrimary,
              fontSize: 16.sp,
              fontWeight: AppFontWeight.bold,
            ),
          ),
          verticalSpacing(8),
          Text(
            isSearch ? l10n.searchFavoritesEmptySub : l10n.scanStorageToLoad,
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
