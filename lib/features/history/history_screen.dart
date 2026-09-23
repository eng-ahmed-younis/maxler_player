import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/helpers/helpers.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/features/history/bloc/history_bloc.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/features/history/bloc/history_event.dart';
import 'package:maxler_player/features/history/bloc/history_state.dart';
import 'package:maxler_player/features/videos/video_player_screen.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/core/theme/system/app_system_bar_style.dart';
import 'package:maxler_player/features/main/widgets/main_mini_player.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/theme/maxler_typography.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => serviceLocator<HistoryBloc>()..add(const HistoryEvent.loadHistory()),
      child: BlocBuilder<HistoryBloc, HistoryState>(
        builder: (context, state) {
          final appColors = context.appColors;
          final l10n = context.l10n;

          return DefaultTabController(
            length: 2,
            child: AnnotatedRegion<SystemUiOverlayStyle>(
              value: AppSystemBarStyle.styleFor(context),
              child: Scaffold(
              backgroundColor: appColors.surface,
              appBar: AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                leading: IconButton(
                  icon: Icon(
                    Directionality.of(context) == TextDirection.rtl
                        ? Icons.arrow_forward_rounded
                        : Icons.arrow_back_rounded,
                    color: appColors.textPrimary,
                  ),
                  onPressed: () {
                    context.read<HomeBloc>().add(const HomeEvent.loadHomeMedia());
                    context.pop();
                  },
                ),
                title: Text(
                  l10n.historyTitle,
                  style: MaxlerTypography.titleSemiBold18(appColors.textPrimary).copyWith(
                    fontWeight: AppFontWeight.bold,
                  ),
                ),
                actions: [
                  if (state.recentAudios.isNotEmpty || state.recentVideos.isNotEmpty)
                    TextButton.icon(
                      onPressed: () {
                        context.read<HistoryBloc>().add(const HistoryEvent.clearHistory());
                        context.read<HomeBloc>().add(const HomeEvent.loadHomeMedia());
                      },
                      icon: Icon(Icons.delete_sweep_rounded, color: appColors.primaryGold, size: 18.sp),
                      label: Text(
                        l10n.clearHistory,
                        style: MaxlerTypography.bodyRegular12(appColors.primaryGold).copyWith(
                          fontWeight: AppFontWeight.semiBold,
                        ),
                      ),
                    ),
                ],
                bottom: TabBar(
                  indicatorColor: appColors.primaryGold,
                  labelColor: appColors.primaryGold,
                  unselectedLabelColor: appColors.textSecondary,
                  tabs: [
                    Tab(text: '${l10n.navMusic} (${state.recentAudios.length})'),
                    Tab(text: '${l10n.navVideos} (${state.recentVideos.length})'),
                  ],
                ),
              ),
              body: state.isLoading
                  ? Center(child: CircularProgressIndicator(color: appColors.primaryGold))
                  : TabBarView(
                      children: [
                        // Audio History List
                        state.recentAudios.isEmpty
                            ? _buildEmptyState(context, appColors, l10n.noHistoryYet, Icons.headphones_rounded)
                            : ListView.separated(
                                padding: EdgeInsets.all(16.r),
                                itemCount: state.recentAudios.length,
                                separatorBuilder: (context, index) => SizedBox(height: 10.h),
                                itemBuilder: (context, index) {
                                  final track = state.recentAudios[index];
                                  return Container(
                                    decoration: BoxDecoration(
                                      color: appColors.surfaceContainerLow.withValues(alpha: 0.4),
                                      borderRadius: BorderRadius.circular(12.r),
                                      border: Border.all(color: appColors.outline.withValues(alpha: 0.1)),
                                    ),
                                    child: Material(
                                      color: Colors.transparent,
                                      borderRadius: BorderRadius.circular(12.r),
                                      child: InkWell(
                                        onTap: () {
                                          context.read<HomeBloc>().add(HomeEvent.playTrack(track: track));
                                          UiHelper.showSnackBar(
                                            context,
                                            message: 'Playing "${track.title}"',
                                            icon: Icons.play_arrow_rounded,
                                          );
                                        },
                                        borderRadius: BorderRadius.circular(12.r),
                                        child: Padding(
                                          padding: EdgeInsets.all(12.r),
                                          child: Row(
                                            children: [
                                              Container(
                                                padding: EdgeInsets.all(10.r),
                                                decoration: BoxDecoration(
                                                  color: appColors.primaryGold.withValues(alpha: 0.15),
                                                  borderRadius: BorderRadius.circular(10.r),
                                                ),
                                                child: Icon(Icons.music_note_rounded, color: appColors.primaryGold, size: 20.sp),
                                              ),
                                              SizedBox(width: 12.w),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      track.title,
                                                      style: MaxlerTypography.bodyRegular14(appColors.textPrimary).copyWith(
                                                        fontWeight: AppFontWeight.semiBold,
                                                      ),
                                                      maxLines: 1,
                                                      overflow: TextOverflow.ellipsis,
                                                    ),
                                                    SizedBox(height: 2.h),
                                                    Text(
                                                      '${track.artist} • ${track.durationFormatted}',
                                                      style: MaxlerTypography.bodyRegular12(appColors.textSecondary),
                                                      maxLines: 1,
                                                      overflow: TextOverflow.ellipsis,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              SizedBox(width: 8.w),
                                              Container(
                                                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                                                decoration: BoxDecoration(
                                                  color: appColors.primaryGold.withValues(alpha: 0.2),
                                                  borderRadius: BorderRadius.circular(4.r),
                                                ),
                                                child: Text(
                                                  track.fileFormat.toUpperCase(),
                                                  style: MaxlerTypography.labelMedium11(appColors.primaryGold).copyWith(
                                                    fontSize: 9.sp,
                                                    fontWeight: AppFontWeight.extraBold,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),

                        // Video History List
                        state.recentVideos.isEmpty
                            ? _buildEmptyState(context, appColors, l10n.noHistoryYet, Icons.videocam_rounded)
                            : ListView.separated(
                                padding: EdgeInsets.all(16.r),
                                itemCount: state.recentVideos.length,
                                separatorBuilder: (context, index) => SizedBox(height: 10.h),
                                itemBuilder: (context, index) {
                                  final video = state.recentVideos[index];
                                  return Container(
                                    decoration: BoxDecoration(
                                      color: appColors.surfaceContainerLow.withValues(alpha: 0.4),
                                      borderRadius: BorderRadius.circular(12.r),
                                      border: Border.all(color: appColors.outline.withValues(alpha: 0.1)),
                                    ),
                                    child: Material(
                                      color: Colors.transparent,
                                      borderRadius: BorderRadius.circular(12.r),
                                      child: InkWell(
                                        onTap: () {
                                          Navigator.of(context).push(
                                            MaterialPageRoute(
                                              builder: (context) => VideoPlayerScreen(videoFile: video),
                                            ),
                                          );
                                        },
                                        borderRadius: BorderRadius.circular(12.r),
                                        child: Padding(
                                          padding: EdgeInsets.all(12.r),
                                          child: Row(
                                            children: [
                                              Container(
                                                padding: EdgeInsets.all(10.r),
                                                decoration: BoxDecoration(
                                                  color: appColors.primaryGold.withValues(alpha: 0.15),
                                                  borderRadius: BorderRadius.circular(10.r),
                                                ),
                                                child: Icon(Icons.movie_rounded, color: appColors.primaryGold, size: 20.sp),
                                              ),
                                              SizedBox(width: 12.w),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      video.title,
                                                      style: MaxlerTypography.bodyRegular14(appColors.textPrimary).copyWith(
                                                        fontWeight: AppFontWeight.semiBold,
                                                      ),
                                                      maxLines: 1,
                                                      overflow: TextOverflow.ellipsis,
                                                    ),
                                                    SizedBox(height: 2.h),
                                                    Text(
                                                      '${video.resolution} • ${video.durationFormatted}',
                                                      style: MaxlerTypography.bodyRegular12(appColors.textSecondary),
                                                      maxLines: 1,
                                                      overflow: TextOverflow.ellipsis,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              SizedBox(width: 8.w),
                                              Icon(
                                                Icons.play_circle_fill_rounded,
                                                color: appColors.primaryGold,
                                                size: 24.sp,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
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
          ),
        );
      },
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, dynamic appColors, String message, IconData icon) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 56.sp, color: appColors.textSecondary.withValues(alpha: 0.4)),
          SizedBox(height: 16.h),
          Text(
            message,
            style: MaxlerTypography.bodyMedium15(appColors.textSecondary).copyWith(
              fontWeight: AppFontWeight.semiBold,
            ),
          ),
        ],
      ),
    );
  }
}
