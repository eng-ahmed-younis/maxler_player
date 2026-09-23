import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/helpers/helpers.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/features/videos/video_player_screen.dart';
import 'package:maxler_player/features/videos/widgets/widgets.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class VideosScreen extends StatefulWidget {
  const VideosScreen({super.key});

  @override
  State<VideosScreen> createState() => _VideosScreenState();
}

class _VideosScreenState extends State<VideosScreen>
    with AutomaticKeepAliveClientMixin {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final appColors = context.appColors;

    return BlocBuilder<HomeBloc, HomeState>(
      buildWhen: (previous, current) =>
          !listEquals(previous.videoFiles, current.videoFiles) ||
          previous.videoCount != current.videoCount ||
          previous.searchQuery != current.searchQuery,
      builder: (context, state) {
        final allVideos = state.videoFiles;
        final filteredVideos = _searchQuery.isEmpty
            ? allVideos
            : allVideos.where((v) {
                final query = _searchQuery.toLowerCase().trim();
                final terms = query.split(RegExp(r'\s+'));
                final combined = '${v.title} ${v.path} ${v.tags.join(' ')}'.toLowerCase();
                return combined.contains(query) || terms.any((term) => combined.contains(term));
              }).toList();

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              verticalSpacing(12),

              // Section Header
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      context.l10n.moviesAndShows,
                      style: TextStyle(
                        color: appColors.textPrimary,
                        fontSize: 18.sp,
                        fontWeight: AppFontWeight.bold,
                      ),
                    ),
                    Text(
                      context.l10n.filesCount(
                        filteredVideos.isNotEmpty
                            ? filteredVideos.length.toString()
                            : (_searchQuery.isEmpty
                                ? state.videoCount.toString()
                                : '0'),
                      ),
                      style: TextStyle(
                        color: appColors.primaryGold,
                        fontSize: 13.sp,
                        fontWeight: AppFontWeight.semiBold,
                      ),
                    ),
                  ],
                ),
              ),
              verticalSpacing(12),

              // Search Bar
              VideoSearchBar(
                controller: _searchController,
                onChanged: (query) {
                  setState(() {
                    _searchQuery = query;
                  });
                  context
                      .read<HomeBloc>()
                      .add(HomeEvent.searchMedia(query: query));
                },
                onClear: () {
                  setState(() {
                    _searchQuery = '';
                  });
                  context
                      .read<HomeBloc>()
                      .add(const HomeEvent.searchMedia(query: ''));
                },
              ),
              verticalSpacing(16),

              // Video List or Empty State
              if (allVideos.isEmpty)
                Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 36.h),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.video_library_outlined,
                          color: appColors.primaryGold.withValues(alpha: 0.5),
                          size: 48.sp,
                        ),
                        verticalSpacing(12),
                        Text(
                          context.l10n.selectTrackOrScan,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: appColors.textSecondary,
                            fontSize: 14.sp,
                            fontWeight: AppFontWeight.medium,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else if (filteredVideos.isEmpty)
                Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 36.h),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off_rounded,
                          color: appColors.primaryGold.withValues(alpha: 0.5),
                          size: 48.sp,
                        ),
                        verticalSpacing(12),
                        Text(
                          context.l10n.noVideosFound,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: appColors.textSecondary,
                            fontSize: 14.sp,
                            fontWeight: AppFontWeight.medium,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  itemCount: filteredVideos.length,
                  separatorBuilder: (context, index) => SizedBox(height: 14.h),
                  itemBuilder: (context, index) {
                    final video = filteredVideos[index];
                    return _buildRealVideoCard(context, appColors, video);
                  },
                ),
              verticalSpacing(24),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRealVideoCard(
    BuildContext context,
    AppThemeColors appColors,
    LocalVideoFile video,
  ) {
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
            // Thumbnail Preview Container
            SizedBox(
              height: 150.h,
              width: double.infinity,
              child: ClipRRect(
                borderRadius:
                    BorderRadius.vertical(top: Radius.circular(16.r)),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (video.thumbnailBytes != null)
                      Image.memory(
                        video.thumbnailBytes!,
                        fit: BoxFit.cover,
                      )
                    else if (video.thumbnailUrl != null &&
                        video.thumbnailUrl!.isNotEmpty)
                      Image.network(
                        video.thumbnailUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Color(0xFF2B251A),
                                Color(0xFF191712),
                                Color(0xFF0F0E0C),
                              ],
                            ),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.movie_creation_outlined,
                              color: appColors.primaryGold
                                  .withValues(alpha: 0.25),
                              size: 48.sp,
                            ),
                          ),
                        ),
                      )
                    else
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color(0xFF2B251A),
                              Color(0xFF191712),
                              Color(0xFF0F0E0C),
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

                    // Top Left Badges
                    Positioned(
                      top: 10.h,
                      left: 10.w,
                      child: Row(
                        children: video.tags.map((tag) {
                          return Container(
                            margin: EdgeInsets.only(right: 6.w),
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 4.h,
                            ),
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
                                fontWeight: AppFontWeight.bold,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),

                    // Center Play Overlay
                    Center(
                      child: Container(
                        width: 48.r,
                        height: 48.r,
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
                          size: 30.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Details Row
            Padding(
              padding: EdgeInsets.all(12.r),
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
                            fontWeight: AppFontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          '${video.resolution} • ${video.fileSizeFormatted}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: appColors.textSecondary,
                            fontSize: 11.sp,
                            fontWeight: AppFontWeight.regular,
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
