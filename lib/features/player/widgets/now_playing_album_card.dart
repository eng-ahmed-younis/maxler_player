import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:on_audio_query/on_audio_query.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class NowPlayingAlbumCard extends StatefulWidget {
  final LocalAudioTrack? activeTrack;
  final String formatSpec;
  final bool isPlaying;

  const NowPlayingAlbumCard({
    super.key,
    this.activeTrack,
    this.formatSpec = 'FLAC 96KHZ/24-BIT',
    this.isPlaying = true,
  });

  @override
  State<NowPlayingAlbumCard> createState() => _NowPlayingAlbumCardState();
}

class _NowPlayingAlbumCardState extends State<NowPlayingAlbumCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 18),
      vsync: this,
    );
    if (widget.isPlaying) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant NowPlayingAlbumCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying != oldWidget.isPlaying) {
      if (widget.isPlaying) {
        _controller.repeat();
      } else {
        _controller.stop();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final trackId = widget.activeTrack?.id;

    return Center(
      child: Container(
        width: 310.w,
        height: 310.w,
        decoration: BoxDecoration(
          color: appColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(32.r),
          border: Border.all(
            color: appColors.primaryGold.withValues(alpha: 0.4),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: appColors.primaryGold.withValues(alpha: 0.18),
              blurRadius: 35,
              spreadRadius: 3,
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 24,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Rotating Vinyl Record Disc with Grooves & Center Album Art Label
            RotationTransition(
              turns: _controller,
              child: Container(
                width: 250.w,
                height: 250.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: appColors.surfaceContainer,
                  border: Border.all(
                    color: appColors.primaryGold.withValues(alpha: 0.35),
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 12,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Vinyl Grooves Paint
                    CustomPaint(
                      size: Size(250.w, 250.w),
                      painter: _VinylGroovesPainter(goldColor: appColors.primaryGold),
                    ),

                    // Glossy Vinyl Sheen Overlay (Specular highlight reflection)
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: SweepGradient(
                          colors: [
                            Colors.white.withValues(alpha: 0.0),
                            Colors.white.withValues(alpha: 0.08),
                            Colors.white.withValues(alpha: 0.0),
                            Colors.white.withValues(alpha: 0.08),
                            Colors.white.withValues(alpha: 0.0),
                          ],
                          stops: const [0.0, 0.25, 0.5, 0.75, 1.0],
                        ),
                      ),
                    ),

                    // Center Album Art Label (Circular label on the vinyl record)
                    Container(
                      width: 104.w,
                      height: 104.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: appColors.primaryGold,
                          width: 2.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.3),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: _buildArtworkContent(appColors, trackId),
                      ),
                    ),

                    // Center Spindle Hole Pin
                    Container(
                      width: 16.w,
                      height: 16.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: appColors.surfaceContainerHigh,
                        border: Border.all(
                          color: appColors.primaryGold,
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: Container(
                          width: 5.w,
                          height: 5.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: appColors.primaryGold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom Right Spec Badge Pill: Format Spec
            Positioned(
              bottom: 16.h,
              right: 16.w,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: appColors.surfaceContainer.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(50.r),
                  border: Border.all(
                    color: appColors.primaryGold.withValues(alpha: 0.6),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.graphic_eq_rounded,
                      color: appColors.primaryGold,
                      size: 14.sp,
                    ),
                    SizedBox(width: 6.w),
                    Text(
                      widget.formatSpec,
                      style: TextStyle(
                        color: appColors.primaryGold,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildArtworkContent(AppThemeColors appColors, int? trackId) {
    final track = widget.activeTrack;
    if (track != null && track.albumArtUri != null && track.albumArtUri!.isNotEmpty) {
      if (track.albumArtUri!.startsWith('assets/') || track.albumArtUri!.startsWith('asset:///')) {
        final assetPath = track.albumArtUri!.replaceFirst('asset:///', '');
        return Image.asset(
          assetPath,
          width: 104.w,
          height: 104.w,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => _buildFallbackQueryWidget(appColors, trackId),
        );
      } else if (File(track.albumArtUri!).existsSync()) {
        return Image.file(
          File(track.albumArtUri!),
          width: 104.w,
          height: 104.w,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => _buildFallbackQueryWidget(appColors, trackId),
        );
      }
    }
    return _buildFallbackQueryWidget(appColors, trackId);
  }

  Widget _buildFallbackQueryWidget(AppThemeColors appColors, int? trackId) {
    if (trackId != null && trackId > 0) {
      return QueryArtworkWidget(
        id: trackId,
        type: ArtworkType.AUDIO,
        artworkWidth: 104.w,
        artworkHeight: 104.w,
        quality: 100,
        artworkFit: BoxFit.cover,
        nullArtworkWidget: _buildDefaultLabel(appColors),
        errorBuilder: (context, error, stackTrace) => _buildDefaultLabel(appColors),
      );
    }
    return _buildDefaultLabel(appColors);
  }

  Widget _buildDefaultLabel(AppThemeColors appColors) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            appColors.primaryGold,
            appColors.primaryGoldLight,
            appColors.primaryGoldDark,
          ],
        ),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.graphic_eq_rounded,
              color: appColors.onPrimary,
              size: 18.sp,
            ),
            SizedBox(height: 1.h),
            Text(
              'MAXLER',
              style: TextStyle(
                color: appColors.onPrimary,
                fontSize: 8.sp,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VinylGroovesPainter extends CustomPainter {
  final Color goldColor;
  _VinylGroovesPainter({required this.goldColor});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;

    for (double r = radius * 0.35; r < radius * 0.95; r += 5.5) {
      paint.color = goldColor.withValues(alpha: 0.05 + (r % 11 == 0 ? 0.04 : 0.012));
      canvas.drawCircle(center, r, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
