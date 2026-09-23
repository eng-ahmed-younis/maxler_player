import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/widgets/marquee_text.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class HomeGreetingHeader extends StatefulWidget {
  final int tracksCount;
  final int videosCount;
  final bool isScanning;
  final VoidCallback? onShufflePressed;
  final VoidCallback? onRescanPressed;

  const HomeGreetingHeader({
    super.key,
    this.tracksCount = 2418,
    this.videosCount = 142,
    this.isScanning = false,
    this.onShufflePressed,
    this.onRescanPressed,
  });

  @override
  State<HomeGreetingHeader> createState() => _HomeGreetingHeaderState();
}

class _HomeGreetingHeaderState extends State<HomeGreetingHeader> {
  Timer? _timer;
  late String _currentTime;

  @override
  void initState() {
    super.initState();
    _currentTime = _formatCurrentTime();
    _timer = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted) {
        setState(() {
          _currentTime = _formatCurrentTime();
        });
      }
    });
  }

  String _formatCurrentTime() {
    return DateFormat('hh:mm a').format(DateTime.now());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _getGreetingMessage(BuildContext context) {
    final hour = DateTime.now().hour;
    if (hour >= 5 && hour < 12) {
      return context.l10n.goodMorning;
    } else if (hour >= 12 && hour < 17) {
      return context.l10n.goodAfternoon;
    } else {
      return context.l10n.goodEvening;
    }
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final greeting = _getGreetingMessage(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildOnDeviceBadge(appColors, context),
              _buildLiveTimeBadge(appColors, _currentTime),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: _FantasticGreetingEffect(
                  child: SizedBox(
                    height: 42.h,
                    child: MarqueeText(
                      text: greeting,
                      isPlaying: true,
                      style: TextStyle(
                        color: appColors.textPrimary,
                        fontSize: 32.sp,
                        fontWeight: AppFontWeight.bold,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ),
                ),
              ),
              _buildStatsPill(appColors, context),
            ],
          ),
          SizedBox(height: 20.h),
          Row(
            children: [
              Expanded(
                child: _buildPrimaryActionButton(
                  appColors: appColors,
                  icon: Icons.shuffle_rounded,
                  label: context.l10n.shuffleMusic,
                  onTap: widget.onShufflePressed,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: _buildSecondaryActionButton(
                  context: context,
                  appColors: appColors,
                  icon: Icons.sync_rounded,
                  label: context.l10n.rescanStorage,
                  isScanning: widget.isScanning,
                  onTap: widget.onRescanPressed,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOnDeviceBadge(AppThemeColors appColors, BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.verified_rounded,
          color: appColors.primaryGold,
          size: 18.sp,
        ),
        SizedBox(width: 6.w),
        Text(
          context.l10n.onDeviceBadge,
          style: TextStyle(
            color: appColors.primaryGold,
            fontSize: 13.sp,
            fontWeight: AppFontWeight.extraBold,
            letterSpacing: 1.1,
          ),
        ),
      ],
    );
  }

  Widget _buildLiveTimeBadge(AppThemeColors appColors, String timeStr) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: appColors.primaryGold.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.access_time_rounded,
            color: appColors.primaryGold,
            size: 13.sp,
          ),
          SizedBox(width: 4.w),
          Text(
            timeStr,
            style: TextStyle(
              color: appColors.primaryGold,
              fontSize: 12.sp,
              fontWeight: AppFontWeight.semiBold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsPill(AppThemeColors appColors, BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(50.r),
        border: Border.all(
          color: appColors.outline.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8.r,
            height: 8.r,
            decoration: BoxDecoration(
              color: appColors.primaryGold,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 4.w),
          Text(
            context.l10n.tracksAndVideosCount(
              _formatNumber(widget.tracksCount),
              _formatNumber(widget.videosCount),
            ),
            style: TextStyle(
              color: appColors.textPrimary,
              fontSize: 11.sp,
              fontWeight: AppFontWeight.medium,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrimaryActionButton({
    required AppThemeColors appColors,
    required IconData icon,
    required String label,
    VoidCallback? onTap,
  }) {
    return Container(
      height: 50.h,
      decoration: BoxDecoration(
        color: appColors.primaryGold,
        borderRadius: BorderRadius.circular(14.r),
        boxShadow: [
          BoxShadow(
            color: appColors.primaryGold.withValues(alpha: 0.2),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(14.r),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14.r),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: appColors.onPrimary,
                size: 22.sp,
              ),
              SizedBox(width: 8.w),
              Text(
                label,
                style: TextStyle(
                  color: appColors.onPrimary,
                  fontSize: 15.sp,
                  fontWeight: AppFontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSecondaryActionButton({
    required BuildContext context,
    required AppThemeColors appColors,
    required IconData icon,
    required String label,
    required bool isScanning,
    VoidCallback? onTap,
  }) {
    return Container(
      height: 50.h,
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: isScanning
              ? appColors.primaryGold.withValues(alpha: 0.5)
              : appColors.outline.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(14.r),
        child: InkWell(
          onTap: isScanning ? null : onTap,
          borderRadius: BorderRadius.circular(14.r),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _RotatingIcon(
                icon: icon,
                color: isScanning ? appColors.primaryGold : appColors.textPrimary,
                size: 22.sp,
                isRotating: isScanning,
              ),
              SizedBox(width: 8.w),
              Text(
                label,
                style: TextStyle(
                  color: isScanning ? appColors.primaryGold : appColors.textPrimary,
                  fontSize: 15.sp,
                  fontWeight: AppFontWeight.semiBold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatNumber(int number) {
    return number.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    );
  }
}

class _FantasticGreetingEffect extends StatefulWidget {
  final Widget child;
  const _FantasticGreetingEffect({required this.child});

  @override
  State<_FantasticGreetingEffect> createState() => _FantasticGreetingEffectState();
}

class _FantasticGreetingEffectState extends State<_FantasticGreetingEffect>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 5),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = _controller.value * 2 * math.pi;

        return Stack(
          clipBehavior: Clip.none,
          children: [
            // Glowing pulsing radial aura behind greeting
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFFD4AF37).withValues(alpha: 0.15 + 0.1 * math.sin(t)),
                      const Color(0xFFD4AF37).withValues(alpha: 0.0),
                    ],
                    radius: 0.85,
                  ),
                ),
              ),
            ),
            widget.child,
            // Floating rotating star/sparkle 1
            Positioned(
              top: -12 + 10 * math.sin(t),
              right: 15 + 16 * math.cos(t),
              child: Transform.rotate(
                angle: t,
                child: Opacity(
                  opacity: 0.5 + 0.5 * math.sin(t).abs(),
                  child: Icon(
                    Icons.auto_awesome_rounded,
                    color: const Color(0xFFD4AF37),
                    size: 14 + 6 * math.sin(t).abs(),
                  ),
                ),
              ),
            ),
            // Floating rotating sparkle 2
            Positioned(
              bottom: -10 + 10 * math.cos(t),
              left: 25 + 18 * math.sin(t),
              child: Transform.rotate(
                angle: -t,
                child: Opacity(
                  opacity: 0.4 + 0.6 * math.cos(t).abs(),
                  child: Icon(
                    Icons.star_rounded,
                    color: const Color(0xFFE5C158),
                    size: 12 + 5 * math.cos(t).abs(),
                  ),
                ),
              ),
            ),
            // Glowing light orb drifting across
            Positioned(
              top: 5 + 14 * math.sin(t * 1.5),
              right: 90 + 30 * math.cos(t * 0.8),
              child: Opacity(
                opacity: 0.35 + 0.55 * math.sin(t * 2).abs(),
                child: Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD4AF37),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFD4AF37).withValues(alpha: 0.9),
                        blurRadius: 10,
                        spreadRadius: 3,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _RotatingIcon extends StatefulWidget {
  final IconData icon;
  final Color color;
  final double size;
  final bool isRotating;

  const _RotatingIcon({
    required this.icon,
    required this.color,
    required this.size,
    required this.isRotating,
  });

  @override
  State<_RotatingIcon> createState() => _RotatingIconState();
}

class _RotatingIconState extends State<_RotatingIcon>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );
    if (widget.isRotating) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant _RotatingIcon oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isRotating != oldWidget.isRotating) {
      if (widget.isRotating) {
        _controller.repeat();
      } else {
        _controller.stop();
        _controller.reset();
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
    return RotationTransition(
      turns: _controller,
      child: Icon(
        widget.icon,
        color: widget.color,
        size: widget.size,
      ),
    );
  }
}
