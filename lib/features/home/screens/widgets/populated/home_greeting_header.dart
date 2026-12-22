import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/widgets/animated_equalizer_bars.dart';
import 'package:maxler_player/core/widgets/bouncy_pressable.dart';
import 'package:maxler_player/core/widgets/marquee_text.dart';
import 'package:maxler_player/core/widgets/pulsing_glow_container.dart';

class HomeGreetingHeader extends StatelessWidget {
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

  String _getGreetingMessage(BuildContext context) {
    final hour = DateTime.now().hour;
    if (hour >= 5 && hour < 12) {
      return context.currentLocalizations.goodMorning;
    } else if (hour >= 12 && hour < 17) {
      return context.currentLocalizations.goodAfternoon;
    } else {
      return context.currentLocalizations.goodEvening;
    }
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildOnDeviceBadge(appColors, context),
          SizedBox(height: 8.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: SizedBox(
                  height: 42.h,
                  child: MarqueeText(
                    text: _getGreetingMessage(context),
                    isPlaying: true,
                    style: TextStyle(
                      color: appColors.textPrimary,
                      fontSize: 32.sp,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.5,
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
                child: PulsingGlowContainer(
                  glowColor: appColors.primaryGold,
                  borderRadius: BorderRadius.circular(14.r),
                  child: BouncyPressable(
                    onTap: onShufflePressed,
                    child: _buildPrimaryActionButton(
                      appColors: appColors,
                      icon: Icons.shuffle_rounded,
                      label: context.currentLocalizations.shuffleMusic,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: BouncyPressable(
                  onTap: isScanning ? null : onRescanPressed,
                  child: _buildSecondaryActionButton(
                    context: context,
                    appColors: appColors,
                    icon: Icons.sync_rounded,
                    label: context.currentLocalizations.rescanStorage,
                    isScanning: isScanning,
                  ),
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
          size: 20.sp,
        ),
        SizedBox(width: 6.w),
        Text(
          context.currentLocalizations.onDeviceBadge,
          style: TextStyle(
            color: appColors.primaryGold,
            fontSize: 14.sp,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.1,
          ),
        ),
        SizedBox(width: 8.w),
        AnimatedEqualizerBars(
          isPlaying: true,
          color: appColors.primaryGold,
          height: 12.h,
          barCount: 3,
        ),
      ],
    );
  }

  Widget _buildStatsPill(AppThemeColors appColors, BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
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
          SizedBox(width: 8.w),
          Text(
            context.currentLocalizations.tracksAndVideosCount(
              _formatNumber(tracksCount),
              _formatNumber(videosCount),
            ),
            style: TextStyle(
              color: appColors.textPrimary,
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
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
      child: Center(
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
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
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
      child: Center(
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
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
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
  late AnimationController _controller;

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
