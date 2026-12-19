import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/ui_models/more/more_item.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/widgets/animated_equalizer_bars.dart';

class MoreItemCard extends StatelessWidget {
  final MoreItem item;
  final VoidCallback? onTap;

  const MoreItemCard({
    super.key,
    required this.item,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Container(
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: appColors.primaryGold.withValues(alpha: 0.35),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: appColors.primaryGold.withValues(alpha: 0.1),
            blurRadius: 16,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20.r),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20.r),
          child: Padding(
            padding: EdgeInsets.all(16.r),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Emblem Icon Container (Leading)
                Container(
                  width: 52.r,
                  height: 52.r,
                  decoration: BoxDecoration(
                    color: appColors.surfaceContainer,
                    borderRadius: BorderRadius.circular(14.r),
                    border: Border.all(
                      color: appColors.primaryGold.withValues(alpha: 0.4),
                      width: 1.2,
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      item.icon,
                      color: appColors.primaryGold,
                      size: 26.sp,
                    ),
                  ),
                ),
                SizedBox(width: 14.w),

                // Title & Subtitle Column (Body)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: TextStyle(
                          color: appColors.textPrimary,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      if (item.subtitle != null) ...[
                        SizedBox(height: 4.h),
                        Text(
                          item.subtitle!,
                          style: TextStyle(
                            color: appColors.textSecondary,
                            fontSize: 12.sp,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                SizedBox(width: 10.w),

                // Animated Badge Container if available (Trailing)
                if (item.badgeText != null) ...[
                  _MoreItemAnimatedBadge(
                    badgeText: item.badgeText!,
                    color: appColors.primaryGold,
                  ),
                  SizedBox(width: 8.w),
                ],

                // Directional Chevron Icon
                Icon(
                  Icons.chevron_right_rounded,
                  color: appColors.textSecondary,
                  size: 20.sp,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MoreItemAnimatedBadge extends StatefulWidget {
  final String badgeText;
  final Color color;

  const _MoreItemAnimatedBadge({
    required this.badgeText,
    required this.color,
  });

  @override
  State<_MoreItemAnimatedBadge> createState() => _MoreItemAnimatedBadgeState();
}

class _MoreItemAnimatedBadgeState extends State<_MoreItemAnimatedBadge>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textUpper = widget.badgeText.toUpperCase();
    final isLive = textUpper.contains('LIVE') || widget.badgeText.contains('مباشر');

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 10.w,
        vertical: 5.h,
      ),
      decoration: BoxDecoration(
        color: widget.color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: widget.color.withValues(alpha: 0.4),
          width: 1.0,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isLive) ...[
            // Animated Live Audio Equalizer Bars for Radio
            AnimatedEqualizerBars(
              isPlaying: true,
              color: widget.color,
              height: 11.h,
              barCount: 3,
              barWidth: 2.2,
              spacing: 1.5,
            ),
            SizedBox(width: 5.w),
          ] else ...[
            // Pulsing Glow Signal Dot for Online Music
            FadeTransition(
              opacity: Tween<double>(begin: 0.3, end: 1.0).animate(
                CurvedAnimation(
                  parent: _controller,
                  curve: Curves.easeInOut,
                ),
              ),
              child: Container(
                width: 7.r,
                height: 7.r,
                decoration: BoxDecoration(
                  color: widget.color,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: widget.color.withValues(alpha: 0.6),
                      blurRadius: 6,
                      spreadRadius: 1,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: 5.w),
          ],
          Text(
            widget.badgeText,
            style: TextStyle(
              color: widget.color,
              fontSize: 11.sp,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}
