import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:maxler_player/core/database/usecase/is_favorite_use_case.dart';
import 'package:maxler_player/core/database/usecase/toggle_favorite_use_case.dart';
import 'package:maxler_player/core/domain/domain.dart';
import 'package:maxler_player/core/service/audio/api/audio_player_service.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/theme/system/app_system_bar_style.dart';
import 'package:maxler_player/core/utils/app_side_effect.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/widgets/animated_equalizer_bars.dart';
import 'package:maxler_player/core/widgets/app_empty_state_widget.dart';
import 'package:maxler_player/core/widgets/bouncy_pressable.dart';
import 'package:maxler_player/core/widgets/app_error_dialog.dart';
import 'package:maxler_player/core/widgets/app_error_state_widget.dart';
import 'package:maxler_player/core/widgets/fade_slide_in.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/model/online_track.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/bloc/online_music_bloc.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/bloc/online_music_event.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/bloc/online_music_state.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/widgets/online_music_region_chips.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/widgets/quran_reminder_banner.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/widgets/online_music_search_bar.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/widgets/online_music_top_bar.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/widgets/online_track_player_sheet.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/widgets/trending_tracks_bottom_sheet.dart';

class OnlineMusicScreen extends StatefulWidget {
  const OnlineMusicScreen({super.key});

  @override
  State<OnlineMusicScreen> createState() => _OnlineMusicScreenState();
}

class _OnlineMusicScreenState extends State<OnlineMusicScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<OnlineMusicBloc>().add(const FetchTrendingArtists());
      context.read<OnlineMusicBloc>().add(const FetchOnlineTracks());
      context.read<OnlineMusicBloc>().add(const SyncActiveTrack());
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Helper method encapsulating side-effect listen conditions
  bool _shouldListenForError(OnlineMusicState previous, OnlineMusicState current) {
    return previous.effectId != current.effectId &&
        current.effect == AppSideEffect.showMessage &&
        current.failure != null;
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.currentLocalizations;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppSystemBarStyle.styleFor(context),
      child: Scaffold(
        backgroundColor: appColors.background,
        appBar: const OnlineMusicTopBar(),
        body: BlocConsumer<OnlineMusicBloc, OnlineMusicState>(
          listenWhen: _shouldListenForError,
          listener: (context, state) {
            final failure = state.failure ?? const ConnectionFailure();
            AppErrorDialog.show(
              context,
              failure: failure,
              onRetry: () {
                context.read<OnlineMusicBloc>().add(const FetchOnlineTracks());
                context.read<OnlineMusicBloc>().add(const FetchTrendingArtists());
              },
            );
          },
          builder: (context, state) {
            if (state.status == OnlineMusicStatus.loading && state.tracks.isEmpty) {
              return Center(
                child: CircularProgressIndicator(color: appColors.primaryGold),
              );
            }

            if (state.status == OnlineMusicStatus.failure && state.tracks.isEmpty) {
              return AppErrorStateWidget(
                failure: state.failure,
                isOffline: true,
                title: l10n.onlineAudioTitle,
                message: l10n.onlineAudioRequiredMessage,
                onRetry: () {
                  context.read<OnlineMusicBloc>().add(const FetchOnlineTracks());
                  context.read<OnlineMusicBloc>().add(const FetchTrendingArtists());
                },
              );
            }

            return SafeArea(
              top: false,
              child: CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 24.h),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // 1. Search Bar Widget
                          FadeSlideIn(
                            delay: const Duration(milliseconds: 40),
                            child: OnlineMusicSearchBar(controller: _searchController),
                          ),
                          SizedBox(height: 16.h),

                          // 2. Country / Region Filter Section
                          FadeSlideIn(
                            delay: const Duration(milliseconds: 80),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.public_rounded,
                                        color: appColors.primaryGold, size: 15.sp),
                                    SizedBox(width: 6.w),
                                    Text(
                                      context.currentLocalizations.filterByRegion,
                                      style: TextStyle(
                                        color: appColors.textSecondary,
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 8.h),
                                const OnlineMusicRegionChips(),
                              ],
                            ),
                          ),
                          SizedBox(height: 20.h),

                          // 3. Islamic Quran Karim Reminder Banner
                          const FadeSlideIn(
                            delay: Duration(milliseconds: 100),
                            child: QuranReminderBanner(),
                          ),
                          SizedBox(height: 18.h),

                          // 4. Featured Hero Card (Vibrant Multi-Stop Gradient)
                          FadeSlideIn(
                            delay: const Duration(milliseconds: 120),
                            child: _buildFeaturedHeroCard(context),
                          ),
                          SizedBox(height: 24.h),

                          // 4. Trending Tracks Header & List
                          FadeSlideIn(
                            delay: const Duration(milliseconds: 160),
                            child: _buildTrendingHeader(context),
                          ),
                          SizedBox(height: 12.h),
                          FadeSlideIn(
                            delay: const Duration(milliseconds: 180),
                            child: _buildTrendingTracksList(context),
                          ),
                          SizedBox(height: 24.h),

                          // 5. Popular Artists Section (API Driven)
                          FadeSlideIn(
                            delay: const Duration(milliseconds: 200),
                            child: _buildPopularArtistsSection(context),
                          ),
                          SizedBox(height: 24.h),

                          // 6. Featured Artist Live Banner
                          FadeSlideIn(
                            delay: const Duration(milliseconds: 240),
                            child: _buildFeaturedArtistBanner(context),
                          ),
                          SizedBox(height: 24.h),

                          // 7. Discover Albums Section
                          FadeSlideIn(
                            delay: const Duration(milliseconds: 280),
                            child: _buildDiscoverAlbumsSection(context),
                          ),
                          SizedBox(height: 24.h),

                          // 8. Recently Listened Section
                          FadeSlideIn(
                            delay: const Duration(milliseconds: 320),
                            child: _buildRecentlyListenedSection(context),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  // ==================== FEATURED HERO CARD (Vibrant Multi-Stop Gradient) ====================
  Widget _buildFeaturedHeroCard(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.currentLocalizations;

    return BlocBuilder<OnlineMusicBloc, OnlineMusicState>(
      builder: (context, state) {
        final featuredTrack = state.tracks.isNotEmpty ? state.tracks.first : null;
        final title = featuredTrack?.title ?? l10n.latestOnlineSongs;
        final artistName = featuredTrack?.artistName ?? l10n.discoverNewMusic;
        final isPlaying = featuredTrack != null && state.activePlayingTrackId == featuredTrack.id;

        void handleHeroTap() {
          if (featuredTrack != null) {
            final audioPlayerService = serviceLocator<AudioPlayerService>();
            if (isPlaying && audioPlayerService.isPlaying) {
              audioPlayerService.pause();
            } else {
              context.read<OnlineMusicBloc>().add(PlayOnlineTrack(featuredTrack.id));
              OnlineTrackPlayerSheet.show(context, featuredTrack);
            }
          }
        }

        return Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(26.r),
          child: InkWell(
            onTap: handleHeroTap,
            borderRadius: BorderRadius.circular(26.r),
            child: Container(
              height: 190.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(26.r),
                gradient: LinearGradient(
                  colors: [
                    appColors.primaryGold.withValues(alpha: 0.32),
                    appColors.surfaceContainerHigh,
                    appColors.surfaceContainerLow,
                  ],
                  stops: const [0.0, 0.48, 1.0],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                ),
                border: Border.all(
                  color: isPlaying
                      ? appColors.primaryGold
                      : appColors.primaryGold.withValues(alpha: 0.4),
                  width: isPlaying ? 2.0 : 1.4,
                ),
                boxShadow: [
                  BoxShadow(
                    color: appColors.primaryGold.withValues(alpha: isPlaying ? 0.25 : 0.1),
                    blurRadius: isPlaying ? 28 : 18,
                    spreadRadius: isPlaying ? 3 : 1,
                  ),
                ],
              ),
              child: Stack(
                children: [
                  // Decorative Large Vinyl Background Reflection
                  Positioned(
                    left: -20.w,
                    bottom: -20.h,
                    child: Container(
                      width: 140.r,
                      height: 140.r,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: appColors.primaryGold.withValues(alpha: 0.05),
                        border: Border.all(
                          color: appColors.primaryGold.withValues(alpha: 0.1),
                          width: 2,
                        ),
                      ),
                      child: Icon(
                        Icons.music_note_rounded,
                        size: 90.sp,
                        color: appColors.primaryGold.withValues(alpha: 0.1),
                      ),
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.all(20.r),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Top Badge Row: Online Badge + Live Equalizer (if playing)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.h),
                              decoration: BoxDecoration(
                                color: appColors.primaryGold.withValues(alpha: 0.18),
                                borderRadius: BorderRadius.circular(14.r),
                                border: Border.all(
                                  color: appColors.primaryGold.withValues(alpha: 0.45),
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.local_fire_department_rounded,
                                      color: appColors.primaryGold, size: 14.sp),
                                  SizedBox(width: 4.w),
                                  Text(
                                    l10n.onlineHighlights,
                                    style: TextStyle(
                                      color: appColors.primaryGold,
                                      fontSize: 11.5.sp,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (isPlaying)
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                                decoration: BoxDecoration(
                                  color: appColors.primaryGold.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                child: AnimatedEqualizerBars(
                                  isPlaying: true,
                                  color: appColors.primaryGold,
                                  height: 16.h,
                                  barCount: 4,
                                  barWidth: 2.5.w,
                                  spacing: 2.w,
                                ),
                              ),
                          ],
                        ),

                        // Bottom Info & Floating Play Action Button
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            if (featuredTrack?.artworkUrl != null) ...[
                              Container(
                                width: 56.r,
                                height: 56.r,
                                margin: EdgeInsets.only(left: 12.w),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16.r),
                                  border: Border.all(
                                    color: appColors.primaryGold.withValues(alpha: 0.5),
                                    width: 1.5,
                                  ),
                                  image: DecorationImage(
                                    image: NetworkImage(featuredTrack!.artworkUrl!),
                                    fit: BoxFit.cover,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(alpha: 0.3),
                                      blurRadius: 10,
                                    ),
                                  ],
                                ),
                              ),
                            ],

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: appColors.textPrimary,
                                      fontSize: 20.sp,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: -0.3,
                                    ),
                                  ),
                                  SizedBox(height: 5.h),
                                  Text(
                                    featuredTrack != null
                                        ? '$artistName • ${_formatDuration(featuredTrack.durationMs)}'
                                        : artistName,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: appColors.textSecondary,
                                      fontSize: 13.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 12.w),

                            BouncyPressable(
                              onTap: handleHeroTap,
                              child: Container(
                                width: 56.r,
                                height: 56.r,
                                decoration: BoxDecoration(
                                  color: appColors.primaryGold,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: appColors.primaryGold.withValues(alpha: 0.45),
                                      blurRadius: 18,
                                      spreadRadius: 3,
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                                  color: Colors.black,
                                  size: 36.sp,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ==================== TRENDING HEADER ====================
  Widget _buildTrendingHeader(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.currentLocalizations;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          l10n.trendingTracksTitle,
          style: TextStyle(
            color: appColors.textPrimary,
            fontSize: 18.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
        TextButton(
          onPressed: () {
            TrendingTracksBottomSheet.show(context);
          },
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            l10n.seeAll,
            style: TextStyle(
              color: appColors.primaryGold,
              fontSize: 13.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  // ==================== TRENDING TRACKS LIST ====================
  Widget _buildTrendingTracksList(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.currentLocalizations;

    return BlocBuilder<OnlineMusicBloc, OnlineMusicState>(
      builder: (context, state) {
        if (state.status == OnlineMusicStatus.loading && state.tracks.isEmpty) {
          return Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 24.h),
              child: CircularProgressIndicator(color: appColors.primaryGold),
            ),
          );
        }

        if (state.tracks.isEmpty) {
          return AppEmptyStateWidget(
            title: l10n.noTracksAvailable,
            message: l10n.noTracksHint,
            icon: Icons.music_off_rounded,
          );
        }

        return Column(
          children: state.tracks.take(5).map((track) {
            final isPlaying = state.activePlayingTrackId == track.id;
            return _OnlineTrackCard(
              track: track,
              isPlaying: isPlaying,
            );
          }).toList(),
        );
      },
    );
  }

  // ==================== POPULAR ARTISTS SECTION (API DRIVEN) ====================
  Widget _buildPopularArtistsSection(BuildContext context) {
    final appColors = context.appColors;

    return BlocBuilder<OnlineMusicBloc, OnlineMusicState>(
      buildWhen: (previous, current) => previous.artists != current.artists,
      builder: (context, state) {
        if (state.artists.isEmpty) {
          return const SizedBox.shrink();
        }

        final artists = state.artists;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  context.currentLocalizations.topArtists,
                  style: TextStyle(
                    color: appColors.textPrimary,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    context.currentLocalizations.seeAll,
                    style: TextStyle(
                      color: appColors.primaryGold,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              child: Row(
                children: artists.map((artist) {
                  return Container(
                    width: 140.w,
                    margin: EdgeInsets.only(left: 12.w),
                    padding: EdgeInsets.all(12.r),
                    decoration: BoxDecoration(
                      color: appColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        color: appColors.outline.withValues(alpha: 0.12),
                        width: 1,
                      ),
                    ),
                    child: InkWell(
                      onTap: () {
                        _searchController.text = artist.name;
                        context
                            .read<OnlineMusicBloc>()
                            .add(SearchOnlineTracks(artist.name));
                      },
                      borderRadius: BorderRadius.circular(20.r),
                      child: Column(
                        children: [
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              Container(
                                width: 68.r,
                                height: 68.r,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: appColors.surfaceContainer,
                                  border: Border.all(
                                    color: appColors.primaryGold.withValues(alpha: 0.35),
                                    width: 1.5,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(alpha: 0.25),
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: ClipOval(
                                  child: artist.avatarUrl != null
                                      ? Image.network(
                                          artist.avatarUrl!,
                                          fit: BoxFit.cover,
                                          errorBuilder: (context, error, stackTrace) =>
                                              Icon(
                                            Icons.person_rounded,
                                            color: appColors.textPrimary,
                                            size: 30.sp,
                                          ),
                                        )
                                      : Icon(
                                          Icons.person_rounded,
                                          color: appColors.textPrimary,
                                          size: 30.sp,
                                        ),
                                ),
                              ),
                              if (artist.isVerified)
                                Positioned(
                                  right: 0,
                                  bottom: 0,
                                  child: Container(
                                    padding: EdgeInsets.all(3.r),
                                    decoration: BoxDecoration(
                                      color: appColors.surfaceContainerLow,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.verified_rounded,
                                      color: appColors.primaryGold,
                                      size: 16.sp,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          SizedBox(height: 10.h),
                          Text(
                            artist.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: appColors.textPrimary,
                              fontSize: 13.5.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 3.h),
                          Text(
                            '${artist.formattedFollowers} متابع',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: appColors.textSecondary,
                              fontSize: 10.5.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 10.h),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.h),
                            decoration: BoxDecoration(
                              color: appColors.surfaceContainer,
                              borderRadius: BorderRadius.circular(12.r),
                              border: Border.all(
                                color: appColors.primaryGold.withValues(alpha: 0.3),
                                width: 1,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.play_arrow_rounded,
                                  color: appColors.primaryGold,
                                  size: 14.sp,
                                ),
                                SizedBox(width: 3.w),
                                Text(
                                  context.currentLocalizations.listenNow,
                                  style: TextStyle(
                                    color: appColors.primaryGold,
                                    fontSize: 10.5.sp,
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
                }).toList(),
              ),
            ),
          ],
        );
      },
    );
  }

  // ==================== FEATURED ARTIST BANNER ====================
  Widget _buildFeaturedArtistBanner(BuildContext context) {
    final appColors = context.appColors;

    return BlocBuilder<OnlineMusicBloc, OnlineMusicState>(
      buildWhen: (previous, current) => previous.artists != current.artists,
      builder: (context, state) {
        if (state.artists.isEmpty) return const SizedBox.shrink();
        final artist = state.artists.first;

        return Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: appColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(
              color: appColors.primaryGold.withValues(alpha: 0.25),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  _searchController.text = artist.name;
                  context.read<OnlineMusicBloc>().add(SearchOnlineTracks(artist.name));
                },
                child: Container(
                  width: 40.r,
                  height: 40.r,
                  decoration: BoxDecoration(
                    color: appColors.primaryGold,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: appColors.primaryGold.withValues(alpha: 0.3),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.play_arrow_rounded,
                    color: Colors.black,
                    size: 26.sp,
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                      decoration: BoxDecoration(
                        color: appColors.primaryGold.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(
                          color: appColors.primaryGold.withValues(alpha: 0.3),
                          width: 0.8,
                        ),
                      ),
                      child: Text(
                        'Online • الفنان المميز',
                        style: TextStyle(
                          color: appColors.primaryGold,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      '${artist.name} • ${artist.formattedFollowers} متابع',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: appColors.textPrimary,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 12.w),
              CircleAvatar(
                radius: 22.r,
                backgroundColor: appColors.surfaceContainerHigh,
                backgroundImage: artist.avatarUrl != null ? NetworkImage(artist.avatarUrl!) : null,
                child: artist.avatarUrl == null
                    ? Icon(
                        Icons.person_rounded,
                        color: appColors.textSecondary,
                        size: 24.sp,
                      )
                    : null,
              ),
            ],
          ),
        );
      },
    );
  }

  // ==================== DISCOVER ALBUMS ====================
  Widget _buildDiscoverAlbumsSection(BuildContext context) {
    final appColors = context.appColors;

    return BlocBuilder<OnlineMusicBloc, OnlineMusicState>(
      builder: (context, state) {
        if (state.tracks.isEmpty) return const SizedBox.shrink();

        final tracks = state.tracks;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.currentLocalizations.discoverAudioTracks,
              style: TextStyle(
                color: appColors.textPrimary,
                fontSize: 18.sp,
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(height: 12.h),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              child: Row(
                children: tracks.map((track) {
                  return Container(
                    width: 140.w,
                    margin: EdgeInsets.only(left: 12.w),
                    padding: EdgeInsets.all(10.r),
                    decoration: BoxDecoration(
                      color: appColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(18.r),
                      border: Border.all(
                        color: appColors.outline.withValues(alpha: 0.12),
                      ),
                    ),
                    child: InkWell(
                      onTap: () {
                        context.read<OnlineMusicBloc>().add(PlayOnlineTrack(track.id));
                        OnlineTrackPlayerSheet.show(context, track);
                      },
                      borderRadius: BorderRadius.circular(18.r),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 110.h,
                            decoration: BoxDecoration(
                              color: appColors.surfaceContainer,
                              borderRadius: BorderRadius.circular(14.r),
                              image: track.artworkUrl != null
                                  ? DecorationImage(
                                      image: NetworkImage(track.artworkUrl!),
                                      fit: BoxFit.cover,
                                    )
                                  : null,
                            ),
                            child: track.artworkUrl == null
                                ? Center(
                                    child: Icon(
                                      Icons.music_note_rounded,
                                      color: appColors.primaryGold.withValues(alpha: 0.7),
                                      size: 40.sp,
                                    ),
                                  )
                                : null,
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            track.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: appColors.textPrimary,
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            track.artistName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: appColors.textSecondary,
                              fontSize: 11.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        );
      },
    );
  }

  // ==================== RECENTLY LISTENED ====================
  Widget _buildRecentlyListenedSection(BuildContext context) {
    final appColors = context.appColors;

    return BlocBuilder<OnlineMusicBloc, OnlineMusicState>(
      builder: (context, state) {
        final activeTrackId = state.activePlayingTrackId;
        if (activeTrackId == null) return const SizedBox.shrink();

        final activeTrack = state.tracks.cast<OnlineTrack?>().firstWhere(
          (t) => t?.id == activeTrackId,
          orElse: () => null,
        );

        if (activeTrack == null) return const SizedBox.shrink();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.currentLocalizations.nowPlayingHeader,
              style: TextStyle(
                color: appColors.textPrimary,
                fontSize: 18.sp,
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(height: 12.h),
            InkWell(
              onTap: () => OnlineTrackPlayerSheet.show(context, activeTrack),
              child: Container(
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  color: appColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: appColors.primaryGold.withValues(alpha: 0.4),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 36.r,
                      height: 36.r,
                      decoration: BoxDecoration(
                        color: appColors.primaryGold,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.volume_up_rounded,
                        color: Colors.black,
                        size: 20.sp,
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              activeTrack.title,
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
                              '${activeTrack.artistName} • Online',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: appColors.textSecondary,
                                fontSize: 11.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  static String _formatDuration(int ms) {
    final duration = Duration(milliseconds: ms);
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}

class _OnlineTrackCard extends StatefulWidget {
  final OnlineTrack track;
  final bool isPlaying;

  const _OnlineTrackCard({
    required this.track,
    required this.isPlaying,
  });

  @override
  State<_OnlineTrackCard> createState() => _OnlineTrackCardState();
}

class _OnlineTrackCardState extends State<_OnlineTrackCard> {
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _checkFavoriteStatus();
  }

  Future<void> _checkFavoriteStatus() async {
    try {
      final isFav = await serviceLocator<IsFavoriteUseCase>().execute(widget.track.id);
      if (mounted) {
        setState(() {
          _isFavorite = isFav;
        });
      }
    } catch (_) {}
  }

  Future<void> _handleFavoriteToggle() async {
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

  void _showTrackOptionsSheet(
    BuildContext context,
    AppThemeColors appColors,
    OnlineTrack track,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: appColors.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.all(20.r),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 36.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: appColors.outline.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                track.title,
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                track.artistName,
                style: TextStyle(
                  color: appColors.textSecondary,
                  fontSize: 13.sp,
                ),
              ),
              Divider(
                color: appColors.outline.withValues(alpha: 0.15),
                height: 24.h,
              ),
              ListTile(
                leading: Icon(
                  Icons.play_circle_fill_rounded,
                  color: appColors.primaryGold,
                ),
                title: Text(
                  context.currentLocalizations.playTrack,
                  style: TextStyle(color: appColors.textPrimary),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _handleCardTap(context);
                },
              ),
              ListTile(
                leading: Icon(
                  _isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  color: appColors.primaryGold,
                ),
                title: Text(
                  _isFavorite
                      ? context.currentLocalizations.removeFromFavorites
                      : context.currentLocalizations.addToFavorites,
                  style: TextStyle(color: appColors.textPrimary),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _handleFavoriteToggle();
                },
              ),
            ],
          ),
        );
      },
    );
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
              // 1. Artwork Thumbnail with Play / Pause Overlay
              Container(
                width: 50.r,
                height: 50.r,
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
                    isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                    color: isPlaying
                        ? appColors.primaryGold
                        : Colors.white.withValues(alpha: 0.85),
                    size: 26.sp,
                  ),
                ),
              ),
              SizedBox(width: 14.w),

              // 2. Track Title & Artist Info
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
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 3.h),
                    Text(
                      '${track.artistName} • ${_OnlineMusicScreenState._formatDuration(track.durationMs)}',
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
              SizedBox(width: 10.w),

              // 3. Favorite Heart Touch Button (adds to Favorites Screen DB)
              InkWell(
                onTap: _handleFavoriteToggle,
                borderRadius: BorderRadius.circular(12.r),
                child: Container(
                  width: 38.r,
                  height: 38.r,
                  decoration: BoxDecoration(
                    color: appColors.surfaceContainer,
                    borderRadius: BorderRadius.circular(12.r),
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
                    color:
                        _isFavorite ? appColors.primaryGold : appColors.textSecondary,
                    size: 19.sp,
                  ),
                ),
              ),
              SizedBox(width: 8.w),

              // 4. Options Triple-Dot Touch Button
              InkWell(
                onTap: () {
                  _showTrackOptionsSheet(context, appColors, track);
                },
                borderRadius: BorderRadius.circular(12.r),
                child: Container(
                  width: 38.r,
                  height: 38.r,
                  decoration: BoxDecoration(
                    color: appColors.surfaceContainer,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: appColors.outline.withValues(alpha: 0.15),
                    ),
                  ),
                  child: Icon(
                    Icons.more_vert_rounded,
                    color: appColors.textSecondary,
                    size: 20.sp,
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
