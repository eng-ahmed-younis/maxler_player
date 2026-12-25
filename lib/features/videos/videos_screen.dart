import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/constants/storage_keys.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/media/api/local_video_service.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';
import 'package:maxler_player/core/service/storage/storage_service.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/widgets/local_video_thumbnail.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/features/videos/video_player_screen.dart';
import 'package:maxler_player/features/videos/widgets/widgets.dart';

class VideosScreen extends StatefulWidget {
  const VideosScreen({super.key, this.isActive = true});

  final bool isActive;

  @override
  State<VideosScreen> createState() => _VideosScreenState();
}

class _VideosScreenState extends State<VideosScreen>
    with AutomaticKeepAliveClientMixin {
  static const _pageSize = 50;

  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  StreamIterator<LocalVideoFile>? _iterator;
  List<LocalVideoFile> _videos = const [];
  LocalVideoFile? _nextVideo;
  String _searchQuery = '';
  int _page = 0;
  bool _isLoading = false;
  bool _loadFailed = false;
  bool _isGridView = false;
  bool _layoutChanged = false;

  @override
  void initState() {
    super.initState();
    unawaited(_restoreLayout());
    if (widget.isActive) unawaited(_loadPage(0));
  }

  Future<void> _restoreLayout() async {
    try {
      final grid = await serviceLocator<StorageService>().getBool(
        LocalStorageKeys.videosGridViewKey,
      );
      if (mounted && !_layoutChanged && grid != null) {
        setState(() => _isGridView = grid);
      }
    } on Exception {
      // Use the list when no saved preference can be loaded.
    }
  }

  Future<void> _toggleLayout() async {
    final grid = !_isGridView;
    setState(() {
      _layoutChanged = true;
      _isGridView = grid;
    });
    try {
      await serviceLocator<StorageService>().setBool(
        LocalStorageKeys.videosGridViewKey,
        grid,
      );
    } on Exception {
      // Keep the current layout for this session if settings cannot be saved.
    }
  }

  @override
  void didUpdateWidget(covariant VideosScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive && _iterator == null) unawaited(_loadPage(0));
  }

  Future<void> _loadPage(int page, {bool advance = false}) async {
    if (_scrollController.hasClients) _scrollController.jumpTo(0);

    // Forward navigation resumes the stream. A new search or a previous
    // page starts a fresh stream and discards results before that page.
    if (!advance) {
      final previous = _iterator;
      if (previous != null) unawaited(previous.cancel());
      _iterator = StreamIterator(
        serviceLocator<LocalVideoService>()
            .searchVideos(_searchQuery)
            .skip(page * _pageSize),
      );
      _nextVideo = null;
    }
    final iterator = _iterator!;
    final videos = <LocalVideoFile>[?_nextVideo];

    setState(() {
      _page = page;
      _videos = const [];
      _isLoading = true;
      _loadFailed = false;
      _nextVideo = null;
    });

    try {
      while (videos.length < _pageSize && await iterator.moveNext()) {
        videos.add(iterator.current);
      }
      // Keep one lookahead result to decide whether Next should be enabled.
      final nextVideo = videos.length == _pageSize && await iterator.moveNext()
          ? iterator.current
          : null;
      if (!mounted || !identical(_iterator, iterator)) return;
      setState(() {
        _videos = videos;
        _nextVideo = nextVideo;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted || !identical(_iterator, iterator)) return;
      setState(() {
        _isLoading = false;
        _loadFailed = true;
      });
    }
  }

  void _search(String query) {
    final normalized = query.trim();
    if (normalized == _searchQuery) return;
    _searchQuery = normalized;
    unawaited(_loadPage(0));
  }

  @override
  void dispose() {
    final iterator = _iterator;
    if (iterator != null) unawaited(iterator.cancel());
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final appColors = context.appColors;

    return BlocConsumer<HomeBloc, HomeState>(
      listenWhen: (previous, current) =>
          previous.videoLibraryRevision != current.videoLibraryRevision,
      listener: (context, state) {
        if (widget.isActive) {
          unawaited(_loadPage(0));
        } else {
          final iterator = _iterator;
          _iterator = null;
          if (iterator != null) unawaited(iterator.cancel());
        }
      },
      buildWhen: (previous, current) =>
          previous.videoCount != current.videoCount,
      builder: (context, state) {
        final l10n = context.currentLocalizations;
        return CustomScrollView(
          controller: _scrollController,
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 12.h),

                  // Section Header
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            context.currentLocalizations.moviesAndShows,
                            style: TextStyle(
                              color: appColors.textPrimary,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Text(
                          context.currentLocalizations.filesCount(
                            (_searchQuery.isEmpty
                                    ? state.videoCount
                                    : _videos.length)
                                .toString(),
                          ),
                          style: TextStyle(
                            color: appColors.primaryGold,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          onPressed: _toggleLayout,
                          tooltip: _isGridView
                              ? l10n.showAsList
                              : l10n.showAsGrid,
                          icon: Icon(
                            _isGridView
                                ? Icons.view_list_outlined
                                : Icons.grid_view_outlined,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 12.h),

                  // Search Bar
                  VideoSearchBar(
                    controller: _searchController,
                    onChanged: _search,
                    onClear: () => _search(''),
                  ),
                  if (_page > 0 || _nextVideo != null)
                    _buildPageControls(context),
                  SizedBox(height: 16.h),
                ],
              ),
            ),
            // Video List or Empty State
            if (_isLoading)
              const SliverToBoxAdapter(
                child: Center(child: CircularProgressIndicator()),
              )
            else if (_loadFailed)
              SliverToBoxAdapter(
                child: Center(
                  child: TextButton(
                    onPressed: () => unawaited(_loadPage(_page)),
                    child: Text(l10n.retry),
                  ),
                ),
              )
            else if (_videos.isEmpty && _searchQuery.isEmpty)
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 24.h,
                  ),
                  child: Center(
                    child: Text(
                      context.currentLocalizations.selectTrackOrScan,
                      style: TextStyle(
                        color: appColors.textSecondary,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                ),
              )
            else if (_videos.isEmpty)
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 36.h,
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off_rounded,
                          color: appColors.primaryGold.withValues(alpha: 0.5),
                          size: 48.sp,
                        ),
                        SizedBox(height: 12.h),
                        Text(
                          context.currentLocalizations.noVideosFound,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: appColors.textSecondary,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            else
              // Build cards near the viewport so opening the tab does not
              // request a thumbnail for every video.
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                sliver: _isGridView
                    ? SliverGrid.builder(
                        key: const ValueKey('videos-grid'),
                        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 230,
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 10,
                          mainAxisExtent:
                              180 +
                              40 *
                                  (MediaQuery.textScalerOf(context).scale(14) /
                                              14 -
                                          1)
                                      .clamp(0.0, 2.0)
                                      .toDouble(),
                        ),
                        itemCount: _videos.length,
                        itemBuilder: (context, index) => _buildRealVideoCard(
                          context,
                          appColors,
                          _videos[index],
                          compact: true,
                        ),
                      )
                    : SliverList.separated(
                        key: const ValueKey('videos-list'),
                        itemCount: _videos.length,
                        separatorBuilder: (context, index) =>
                            SizedBox(height: 14.h),
                        itemBuilder: (context, index) => _buildRealVideoCard(
                          context,
                          appColors,
                          _videos[index],
                        ),
                      ),
              ),
            if (_videos.isNotEmpty && (_page > 0 || _nextVideo != null))
              SliverToBoxAdapter(child: _buildPageControls(context)),
            SliverToBoxAdapter(child: SizedBox(height: 24.h)),
          ],
        );
      },
    );
  }

  Widget _buildPageControls(BuildContext context) {
    final material = MaterialLocalizations.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          tooltip: material.previousPageTooltip,
          onPressed: !_isLoading && _page > 0
              ? () => unawaited(_loadPage(_page - 1))
              : null,
          icon: Icon(isRtl ? Icons.chevron_right : Icons.chevron_left),
        ),
        Text(material.formatDecimal(_page + 1)),
        IconButton(
          tooltip: material.nextPageTooltip,
          onPressed: !_isLoading && _nextVideo != null
              ? () => unawaited(_loadPage(_page + 1, advance: true))
              : null,
          icon: Icon(isRtl ? Icons.chevron_left : Icons.chevron_right),
        ),
      ],
    );
  }

  Widget _buildRealVideoCard(
    BuildContext context,
    AppThemeColors appColors,
    LocalVideoFile video, {
    bool compact = false,
  }) {
    final preview = ClipRRect(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      child: Stack(
        fit: StackFit.expand,
        children: [
          LocalVideoThumbnail(
            video: video,
            enabled: widget.isActive,
            placeholder: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    appColors.cardGradientStart,
                    appColors.cardGradientMid,
                    appColors.cardGradientEnd,
                  ],
                ),
              ),
              child: Center(
                child: Icon(
                  Icons.movie_creation_outlined,
                  color: appColors.primaryGold.withValues(alpha: 0.25),
                  size: 48.sp,
                ),
              ),
            ),
          ),

          // Top Left Badges
          Positioned(
            top: 10.h,
            left: 10.w,
            child: Row(
              children: (compact ? video.tags.take(1) : video.tags).map((tag) {
                return Container(
                  margin: EdgeInsets.only(right: 6.w),
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(6.r),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.15),
                      width: 0.5,
                    ),
                  ),
                  child: Text(
                    tag,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          // Center Play Overlay
          Center(
            child: Container(
              width: compact ? 34.r : 48.r,
              height: compact ? 34.r : 48.r,
              decoration: BoxDecoration(
                color: appColors.primaryGold,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.4),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(
                Icons.play_arrow_rounded,
                color: Colors.black,
                size: compact ? 22.sp : 30.sp,
              ),
            ),
          ),
        ],
      ),
    );
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => VideoPlayerScreen(videoFile: video),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: appColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: appColors.outline.withValues(alpha: 0.12),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (compact)
              Expanded(child: preview)
            else
              SizedBox(height: 150.h, width: double.infinity, child: preview),

            // Details Row
            Padding(
              padding: EdgeInsets.all(compact ? 8.r : 12.r),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          video.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: appColors.textPrimary,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          video.detailsLabel(),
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
                  GestureDetector(
                    onTap: () => VideoOptionsSheet.show(context, video),
                    child: Icon(
                      Icons.more_vert_rounded,
                      color: appColors.textSecondary,
                      size: 20.sp,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
