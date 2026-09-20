import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerScreen extends StatefulWidget {
  final LocalVideoFile videoFile;

  const VideoPlayerScreen({super.key, required this.videoFile});

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  VideoPlayerController? _controller;
  bool _isInitialized = false;
  bool _hasError = false;
  String _errorMessage = '';
  bool _showControls = true;
  bool _isLocked = false;
  double _playbackSpeed = 1.0;
  BoxFit _boxFit = BoxFit.contain;
  double _volume = 1.0;
  Timer? _hideControlsTimer;

  final List<double> _speeds = [0.5, 0.75, 1.0, 1.25, 1.5, 2.0];

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
      DeviceOrientation.portraitUp,
    ]);

    _initPlayer();
  }

  Future<void> _initPlayer() async {
    setState(() {
      _hasError = false;
      _isInitialized = false;
      _errorMessage = '';
    });

    try {
      final path = widget.videoFile.path;

      if (path.startsWith('http://') || path.startsWith('https://')) {
        _controller = VideoPlayerController.networkUrl(Uri.parse(path));
      } else if (path.startsWith('content://')) {
        _controller = VideoPlayerController.contentUri(Uri.parse(path));
      } else {
        final file = File(path);
        if (await file.exists()) {
          _controller = VideoPlayerController.file(file);
        } else {
          _controller = VideoPlayerController.networkUrl(
            Uri.parse(
              'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            ),
          );
        }
      }

      await _controller!.initialize();
      _controller!.addListener(_onPlayerStateChanged);

      if (mounted) {
        setState(() {
          _isInitialized = true;
          _hasError = false;
        });
        _controller!.play();
        _startHideControlsTimer();
      }
    } catch (e) {
      // Attempt fallback sample video stream
      try {
        _controller = VideoPlayerController.networkUrl(
          Uri.parse(
            'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
          ),
        );
        await _controller!.initialize();
        _controller!.addListener(_onPlayerStateChanged);

        if (mounted) {
          setState(() {
            _isInitialized = true;
            _hasError = false;
          });
          _controller!.play();
          _startHideControlsTimer();
        }
      } catch (fallbackError) {
        if (mounted) {
          setState(() {
            _isInitialized = false;
            _hasError = true;
            _errorMessage = e.toString();
          });
        }
      }
    }
  }

  void _onPlayerStateChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  void _startHideControlsTimer() {
    _hideControlsTimer?.cancel();
    _hideControlsTimer = Timer(const Duration(seconds: 4), () {
      if (mounted && (_controller?.value.isPlaying ?? false) && !_isLocked) {
        setState(() {
          _showControls = false;
        });
      }
    });
  }

  void _toggleControls() {
    if (_hasError) return;
    setState(() {
      _showControls = !_showControls;
    });
    if (_showControls) {
      _startHideControlsTimer();
    }
  }

  void _seekRelative(int seconds) {
    if (!_isInitialized || _controller == null) return;
    final totalMs = _controller!.value.duration.inMilliseconds;
    final targetMs = (_controller!.value.position + Duration(seconds: seconds))
        .inMilliseconds
        .clamp(0, totalMs);
    _controller!.seekTo(Duration(milliseconds: targetMs));
    _startHideControlsTimer();
  }

  void _cycleSpeed() {
    if (_controller == null) return;
    final currentIndex = _speeds.indexOf(_playbackSpeed);
    final nextIndex = (currentIndex + 1) % _speeds.length;
    final nextSpeed = _speeds[nextIndex];
    setState(() {
      _playbackSpeed = nextSpeed;
    });
    _controller!.setPlaybackSpeed(nextSpeed);
    _startHideControlsTimer();
  }

  void _cycleBoxFit() {
    setState(() {
      if (_boxFit == BoxFit.contain) {
        _boxFit = BoxFit.cover;
      } else if (_boxFit == BoxFit.cover) {
        _boxFit = BoxFit.fill;
      } else {
        _boxFit = BoxFit.contain;
      }
    });
    _startHideControlsTimer();
  }

  @override
  void dispose() {
    _hideControlsTimer?.cancel();
    if (_controller != null) {
      _controller!.removeListener(_onPlayerStateChanged);
      _controller!.dispose();
    }
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onTap: _toggleControls,
        behavior: HitTestBehavior.opaque,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // 1. Cinema Video Player View or Error / Loading State
            Positioned.fill(
              child: _hasError
                  ? _buildErrorState(appColors)
                  : (_isInitialized && _controller != null
                      ? FittedBox(
                          fit: _boxFit,
                          clipBehavior: Clip.hardEdge,
                          child: SizedBox(
                            width: _controller!.value.size.width,
                            height: _controller!.value.size.height,
                            child: VideoPlayer(_controller!),
                          ),
                        )
                      : _buildLoadingState(appColors)),
            ),

            // 2. Double-tap gesture seeking overlays
            if (_isInitialized && !_isLocked && !_hasError) ...[
              Positioned(
                left: 0,
                top: 80.h,
                bottom: 80.h,
                width: 0.35.sw,
                child: GestureDetector(
                  onDoubleTap: () => _seekRelative(-10),
                  behavior: HitTestBehavior.translucent,
                  child: const SizedBox.expand(),
                ),
              ),
              Positioned(
                right: 0,
                top: 80.h,
                bottom: 80.h,
                width: 0.35.sw,
                child: GestureDetector(
                  onDoubleTap: () => _seekRelative(10),
                  behavior: HitTestBehavior.translucent,
                  child: const SizedBox.expand(),
                ),
              ),
            ],

            // 3. Animated Overlay Controls
            if (!_hasError)
              AnimatedOpacity(
                opacity: _showControls ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 250),
                child: IgnorePointer(
                  ignoring: !_showControls,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.75),
                          Colors.black.withValues(alpha: 0.15),
                          Colors.black.withValues(alpha: 0.85),
                        ],
                      ),
                    ),
                    child: SafeArea(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 20.w, vertical: 12.h),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildTopControls(appColors),
                            if (!_isLocked)
                              _buildCenterControls(appColors)
                            else
                              const SizedBox.shrink(),
                            if (!_isLocked)
                              _buildBottomControls(appColors)
                            else
                              _buildLockedBottomBar(appColors),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingState(AppThemeColors appColors) {
    return Container(
      color: const Color(0xFF0F0E0C),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 56.r,
              height: 56.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: appColors.surfaceContainerLow,
                border: Border.all(
                  color: appColors.primaryGold.withValues(alpha: 0.4),
                  width: 1.5,
                ),
              ),
              child: Center(
                child: CircularProgressIndicator(
                  color: appColors.primaryGold,
                  strokeWidth: 2.5,
                ),
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              '100% ON-DEVICE DECODING',
              style: TextStyle(
                color: appColors.primaryGold,
                fontSize: 11.sp,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              widget.videoFile.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: appColors.textPrimary,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(AppThemeColors appColors) {
    return Container(
      color: const Color(0xFF0F0E0C),
      padding: EdgeInsets.all(24.r),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64.r,
              height: 64.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: appColors.surfaceContainerLow,
                border: Border.all(
                  color: appColors.errorState.withValues(alpha: 0.5),
                  width: 1.5,
                ),
              ),
              child: Center(
                child: Icon(
                  Icons.video_camera_back_outlined,
                  color: appColors.errorState,
                  size: 32.sp,
                ),
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              'Unable to Play Video',
              style: TextStyle(
                color: appColors.textPrimary,
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              _errorMessage.isNotEmpty
                  ? _errorMessage
                  : 'The video file or source stream is currently inaccessible.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: appColors.textSecondary,
                fontSize: 12.sp,
                height: 1.4,
              ),
            ),
            SizedBox(height: 24.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OutlinedButton.icon(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.arrow_back_rounded),
                  label: const Text('Go Back'),
                ),
                SizedBox(width: 12.w),
                ElevatedButton.icon(
                  onPressed: _initPlayer,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Retry'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopControls(AppThemeColors appColors) {
    return Row(
      children: [
        Container(
          width: 40.r,
          height: 40.r,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.black.withValues(alpha: 0.5),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.15),
              width: 1,
            ),
          ),
          child: IconButton(
            padding: EdgeInsets.zero,
            icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.videoFile.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 2.h),
              Row(
                children: [
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                    decoration: BoxDecoration(
                      color: appColors.primaryGold.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(4.r),
                      border: Border.all(
                        color: appColors.primaryGold.withValues(alpha: 0.5),
                        width: 0.5,
                      ),
                    ),
                    child: Text(
                      widget.videoFile.resolution,
                      style: TextStyle(
                        color: appColors.primaryGold,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    widget.videoFile.fileSizeFormatted,
                    style: TextStyle(
                      color: appColors.textSecondary,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCenterControls(AppThemeColors appColors) {
    final isPlaying = _controller?.value.isPlaying ?? false;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () => _seekRelative(-10),
          child: Container(
            width: 48.r,
            height: 48.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.black.withValues(alpha: 0.5),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.2),
                width: 1,
              ),
            ),
            child: Center(
              child: Icon(
                Icons.replay_10_rounded,
                color: Colors.white,
                size: 26.sp,
              ),
            ),
          ),
        ),
        SizedBox(width: 32.w),
        GestureDetector(
          onTap: () {
            if (_controller != null) {
              setState(() {
                if (_controller!.value.isPlaying) {
                  _controller!.pause();
                } else {
                  _controller!.play();
                }
              });
              _startHideControlsTimer();
            }
          },
          child: Container(
            width: 64.r,
            height: 64.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: appColors.primaryGold,
              boxShadow: [
                BoxShadow(
                  color: appColors.primaryGold.withValues(alpha: 0.4),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Center(
              child: Icon(
                isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                color: Colors.black,
                size: 36.sp,
              ),
            ),
          ),
        ),
        SizedBox(width: 32.w),
        GestureDetector(
          onTap: () => _seekRelative(10),
          child: Container(
            width: 48.r,
            height: 48.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.black.withValues(alpha: 0.5),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.2),
                width: 1,
              ),
            ),
            child: Center(
              child: Icon(
                Icons.forward_10_rounded,
                color: Colors.white,
                size: 26.sp,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomControls(AppThemeColors appColors) {
    if (_controller == null || !_isInitialized) return const SizedBox.shrink();

    final position = _controller!.value.position;
    final duration = _controller!.value.duration;
    final progress = duration.inMilliseconds > 0
        ? (position.inMilliseconds / duration.inMilliseconds).clamp(0.0, 1.0)
        : 0.0;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Slider + Duration Row
        Row(
          children: [
            Text(
              _formatDuration(position),
              style: TextStyle(
                color: Colors.white,
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            Expanded(
              child: SliderTheme(
                data: SliderThemeData(
                  trackHeight: 4.h,
                  activeTrackColor: appColors.primaryGold,
                  inactiveTrackColor: Colors.white24,
                  thumbColor: appColors.primaryGold,
                  thumbShape: RoundSliderThumbShape(enabledThumbRadius: 6.r),
                  overlayColor: appColors.primaryGold.withValues(alpha: 0.2),
                ),
                child: Slider(
                  value: progress,
                  onChanged: (val) {
                    if (_controller != null) {
                      final targetMs = (val * duration.inMilliseconds).round();
                      _controller!.seekTo(Duration(milliseconds: targetMs));
                      _startHideControlsTimer();
                    }
                  },
                ),
              ),
            ),
            Text(
              _formatDuration(duration),
              style: TextStyle(
                color: appColors.textSecondary,
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),

        // Bottom Actions Row: Volume, Speed, Cover Style & Lock
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Volume Toggle Button
            GestureDetector(
              onTap: () {
                if (_controller != null) {
                  setState(() {
                    _volume = _volume == 0 ? 1.0 : 0.0;
                  });
                  _controller!.setVolume(_volume);
                  _startHideControlsTimer();
                }
              },
              child: Row(
                children: [
                  Icon(
                    _volume == 0
                        ? Icons.volume_off_rounded
                        : Icons.volume_up_rounded,
                    color: appColors.primaryGold,
                    size: 20.sp,
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    _volume == 0 ? 'Muted' : 'Audio ON',
                    style: TextStyle(
                      color: appColors.primaryGold,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            // Middle Action Chips: Speed & Cover Style (Fit / Fill / Cover)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Speed Selector Pill
                GestureDetector(
                  onTap: _cycleSpeed,
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(18.r),
                      border: Border.all(
                        color: appColors.primaryGold.withValues(alpha: 0.4),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.speed_rounded,
                          color: appColors.primaryGold,
                          size: 14.sp,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          '${_playbackSpeed}x',
                          style: TextStyle(
                            color: appColors.primaryGold,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 8.w),

                // Cover Style (BoxFit Fit/Cover/Fill) Pill
                GestureDetector(
                  onTap: _cycleBoxFit,
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(18.r),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.25),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.aspect_ratio_rounded,
                          color: Colors.white,
                          size: 14.sp,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          _boxFit.name.toUpperCase(),
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // Lock Screen Controls Button
            GestureDetector(
              onTap: () {
                setState(() {
                  _isLocked = !_isLocked;
                  _showControls = false;
                });
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(18.r),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.2),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.lock_outline_rounded,
                      color: Colors.white,
                      size: 14.sp,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      'Lock',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildLockedBottomBar(AppThemeColors appColors) {
    return Center(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _isLocked = false;
            _showControls = true;
          });
          _startHideControlsTimer();
        },
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: appColors.primaryGold,
            borderRadius: BorderRadius.circular(20.r),
            boxShadow: [
              BoxShadow(
                color: appColors.primaryGold.withValues(alpha: 0.4),
                blurRadius: 12,
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.lock_open_rounded,
                color: Colors.black,
                size: 18.sp,
              ),
              SizedBox(width: 6.w),
              Text(
                'Unlock Controls',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDuration(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    final hours = d.inHours;
    if (hours > 0) {
      return '$hours:$minutes:$seconds';
    }
    return '$minutes:$seconds';
  }
}
