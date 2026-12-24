import 'dart:async';
import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/service/audio/impl/audio_player_handler.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';
import 'package:maxler_player/core/service/media/video_resume_store.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/app_share_helper.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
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
  Timer? _seekFeedbackTimer;
  Timer? _saveProgressTimer;
  int? _lastSavedPosition;
  bool _showSeekFeedback = false;
  String _seekFeedbackText = '';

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
    _saveProgressTimer?.cancel();
    final previous = _controller;
    if (previous != null) {
      _controller = null;
      previous.removeListener(_onPlayerStateChanged);
      if (serviceLocator.isRegistered<AudioPlayerHandler>()) {
        serviceLocator<AudioPlayerHandler>().detachVideoController(previous);
      }
      await previous.dispose();
      if (!mounted) return;
    }
    setState(() {
      _hasError = false;
      _isInitialized = false;
      _errorMessage = '';
    });

    try {
      final path = widget.videoFile.path;
      final uri = Uri.tryParse(path);

      if (uri != null && (uri.scheme == 'http' || uri.scheme == 'https')) {
        _controller = VideoPlayerController.networkUrl(uri);
      } else if (uri != null && uri.scheme == 'content') {
        _controller = VideoPlayerController.contentUri(uri);
      } else {
        final file = uri != null && uri.scheme == 'file'
            ? File.fromUri(uri)
            : File(path);
        if (await file.exists()) {
          if (!mounted) return;
          _controller = VideoPlayerController.file(file);
        } else {
          throw Exception('Local video file does not exist at path: $path');
        }
      }

      await _controller!.initialize();
      try {
        final savedPosition = await VideoResumeStore.positionFor(widget.videoFile);
        if (mounted && savedPosition != null && savedPosition < _controller!.value.duration) {
          await _controller!.seekTo(savedPosition);
        }
      } catch (_) {}
      if (!mounted) return;
      _controller!.addListener(_onPlayerStateChanged);

      if (mounted) {
        setState(() {
          _isInitialized = true;
          _hasError = false;
        });
        _controller!.play();
        _saveProgressTimer = Timer.periodic(const Duration(seconds: 5), (_) {
          if (_controller?.value.isPlaying ?? false) _saveProgress();
        });
        _startHideControlsTimer();
        _attachAudioService();
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isInitialized = false;
          _hasError = true;
          _errorMessage = 'Unable to play local video file: ${e.toString()}';
        });
      }
    }
  }

  void _attachAudioService() {
    try {
      if (_controller != null && _isInitialized) {
        if (serviceLocator.isRegistered<AudioPlayerHandler>()) {
          final audioHandler = serviceLocator<AudioPlayerHandler>();
          audioHandler.attachVideoController(
            videoFile: widget.videoFile,
            controller: _controller!,
          );
        }
      }
    } catch (_) {}
  }

  void _closePlayer() {
    final navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.pop();
    } else {
      context.go(AppRoutes.splash);
    }
  }

  void _onPlayerStateChanged() {
    final value = _controller?.value;
    if (value != null && value.isCompleted) _saveProgress();
    if (mounted) {
      setState(() {});
    }
  }

  void _saveProgress() {
    final value = _controller?.value;
    if (value == null || !value.isInitialized) return;
    final milliseconds = value.position.inMilliseconds;
    if (milliseconds == _lastSavedPosition) return;
    _lastSavedPosition = milliseconds;
    unawaited(VideoResumeStore.save(
      widget.videoFile,
      position: value.position,
      duration: value.duration,
    ).catchError((Object _, StackTrace _) {}));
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

    setState(() {
      _showSeekFeedback = true;
      _seekFeedbackText = seconds > 0 ? '+$seconds s' : '$seconds s';
    });
    _seekFeedbackTimer?.cancel();
    _seekFeedbackTimer = Timer(const Duration(milliseconds: 600), () {
      if (mounted) {
        setState(() {
          _showSeekFeedback = false;
        });
      }
    });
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

  Future<void> _shareVideo() async {
    await AppShareHelper.shareVideoFile(widget.videoFile);
    _startHideControlsTimer();
  }

  @override
  void dispose() {
    _saveProgressTimer?.cancel();
    _saveProgress();
    unawaited(VideoResumeStore.notifyWhenSaved());
    _hideControlsTimer?.cancel();
    _seekFeedbackTimer?.cancel();
    if (_controller != null) {
      try {
        if (serviceLocator.isRegistered<AudioPlayerHandler>()) {
          serviceLocator<AudioPlayerHandler>().detachVideoController(_controller!);
        }
      } catch (_) {}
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

            // 3. Double-tap Seek Visual Feedback Badge
            if (_showSeekFeedback)
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24.r),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.65),
                        borderRadius: BorderRadius.circular(24.r),
                        border: Border.all(
                          color: appColors.primaryGold.withValues(alpha: 0.6),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: appColors.primaryGold.withValues(alpha: 0.25),
                            blurRadius: 16,
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _seekFeedbackText.startsWith('+')
                                ? Icons.forward_10_rounded
                                : Icons.replay_10_rounded,
                            color: appColors.primaryGold,
                            size: 26.sp,
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            _seekFeedbackText,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

            // 4. Animated Frosted Glass Overlay Controls
            if (!_hasError)
              AnimatedOpacity(
                opacity: _showControls ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 250),
                child: IgnorePointer(
                  ignoring: !_showControls,
                  child: ClipRect(
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withValues(alpha: 0.75),
                              Colors.black.withValues(alpha: 0.2),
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
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingState(AppThemeColors appColors) {
    return Container(
      color: const Color(0xFF0B0A08),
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
                  color: appColors.primaryGold.withValues(alpha: 0.5),
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: appColors.primaryGold.withValues(alpha: 0.3),
                    blurRadius: 24,
                    spreadRadius: 4,
                  ),
                ],
              ),
              child: Center(
                child: CircularProgressIndicator(
                  color: appColors.primaryGold,
                  strokeWidth: 3,
                ),
              ),
            ),
            SizedBox(height: 20.h),
            Text(
              context.currentLocalizations.onDeviceDecoding,
              style: TextStyle(
                color: appColors.primaryGold,
                fontSize: 12.sp,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.5,
              ),
            ),
            SizedBox(height: 6.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 32.w),
              child: Text(
                widget.videoFile.title,
                maxLines: 1,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(AppThemeColors appColors) {
    return Container(
      color: const Color(0xFF0B0A08),
      padding: EdgeInsets.all(24.r),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72.r,
              height: 72.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: appColors.surfaceContainerLow,
                border: Border.all(
                  color: appColors.errorState.withValues(alpha: 0.6),
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: appColors.errorState.withValues(alpha: 0.25),
                    blurRadius: 20,
                  ),
                ],
              ),
              child: Center(
                child: Icon(
                  Icons.video_camera_back_outlined,
                  color: appColors.errorState,
                  size: 36.sp,
                ),
              ),
            ),
            SizedBox(height: 20.h),
            Text(
              context.currentLocalizations.unableToPlayVideo,
              style: TextStyle(
                color: appColors.textPrimary,
                fontSize: 20.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              _errorMessage.isNotEmpty
                  ? _errorMessage
                  : context.currentLocalizations.videoInaccessible,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: appColors.textSecondary,
                fontSize: 13.sp,
                height: 1.4,
              ),
            ),
            SizedBox(height: 28.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OutlinedButton.icon(
                  onPressed: _closePlayer,
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                        color: appColors.outline.withValues(alpha: 0.3)),
                    padding:
                        EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                  ),
                  icon: Icon(
                    Directionality.of(context) == TextDirection.rtl
                        ? Icons.arrow_forward_rounded
                        : Icons.arrow_back_rounded,
                  ),
                  label: Text(context.currentLocalizations.goBack),
                ),
                SizedBox(width: 14.w),
                ElevatedButton.icon(
                  onPressed: _initPlayer,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appColors.primaryGold,
                    foregroundColor: Colors.black,
                    padding:
                        EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                  ),
                  icon: const Icon(Icons.refresh_rounded),
                  label: Text(context.currentLocalizations.retry),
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
          width: 42.r,
          height: 42.r,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.black.withValues(alpha: 0.6),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.2),
              width: 1,
            ),
          ),
          child: IconButton(
            padding: EdgeInsets.zero,
            icon: Icon(
              Directionality.of(context) == TextDirection.rtl
                  ? Icons.arrow_forward_rounded
                  : Icons.arrow_back_rounded,
              color: Colors.white,
            ),
            onPressed: _closePlayer,
          ),
        ),
        SizedBox(width: 14.w),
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
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.3,
                ),
              ),
              SizedBox(height: 3.h),
              Row(
                children: [
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                    decoration: BoxDecoration(
                      color: appColors.primaryGold.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(6.r),
                      border: Border.all(
                        color: appColors.primaryGold.withValues(alpha: 0.5),
                        width: 0.8,
                      ),
                    ),
                    child: Text(
                      widget.videoFile.resolution,
                      style: TextStyle(
                        color: appColors.primaryGold,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.5,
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
        SizedBox(width: 12.w),
        Container(
          width: 42.r,
          height: 42.r,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.black.withValues(alpha: 0.6),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.2),
              width: 1,
            ),
          ),
          child: IconButton(
            padding: EdgeInsets.zero,
            icon: const Icon(Icons.share_rounded, color: Colors.white, size: 20),
            onPressed: _shareVideo,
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
            width: 50.r,
            height: 50.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.black.withValues(alpha: 0.6),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.25),
                width: 1,
              ),
            ),
            child: Center(
              child: Icon(
                Icons.replay_10_rounded,
                color: Colors.white,
                size: 28.sp,
              ),
            ),
          ),
        ),
        SizedBox(width: 36.w),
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
            width: 72.r,
            height: 72.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: appColors.primaryGold,
              boxShadow: [
                BoxShadow(
                  color: appColors.primaryGold.withValues(alpha: 0.45),
                  blurRadius: 24,
                  spreadRadius: 4,
                ),
              ],
            ),
            child: Center(
              child: Icon(
                isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                color: Colors.black,
                size: 40.sp,
              ),
            ),
          ),
        ),
        SizedBox(width: 36.w),
        GestureDetector(
          onTap: () => _seekRelative(10),
          child: Container(
            width: 50.r,
            height: 50.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.black.withValues(alpha: 0.6),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.25),
                width: 1,
              ),
            ),
            child: Center(
              child: Icon(
                Icons.forward_10_rounded,
                color: Colors.white,
                size: 28.sp,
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
                fontWeight: FontWeight.w700,
              ),
            ),
            Expanded(
              child: SliderTheme(
                data: SliderThemeData(
                  trackHeight: 5.h,
                  activeTrackColor: appColors.primaryGold,
                  inactiveTrackColor: Colors.white24,
                  thumbColor: appColors.primaryGold,
                  thumbShape: RoundSliderThumbShape(enabledThumbRadius: 7.r),
                  overlayColor: appColors.primaryGold.withValues(alpha: 0.25),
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
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        SizedBox(height: 10.h),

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
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: appColors.primaryGold.withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      _volume == 0
                          ? Icons.volume_off_rounded
                          : Icons.volume_up_rounded,
                      color: appColors.primaryGold,
                      size: 18.sp,
                    ),
                    SizedBox(width: 6.w),
                    Text(
                      _volume == 0 ? context.currentLocalizations.muted : context.currentLocalizations.audioOn,
                      style: TextStyle(
                        color: appColors.primaryGold,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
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
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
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
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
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
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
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
                      context.currentLocalizations.lock,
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
      ],
    );
  }

  Widget _buildLockedBottomBar(AppThemeColors appColors) {
    return Center(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: GestureDetector(
            onTap: () {
              setState(() {
                _isLocked = false;
                _showControls = true;
              });
              _startHideControlsTimer();
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              decoration: BoxDecoration(
                color: appColors.primaryGold,
                borderRadius: BorderRadius.circular(20.r),
                boxShadow: [
                  BoxShadow(
                    color: appColors.primaryGold.withValues(alpha: 0.4),
                    blurRadius: 16,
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
                    context.currentLocalizations.unlockControls,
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
