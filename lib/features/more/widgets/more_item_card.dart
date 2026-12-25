import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/ui_models/more/more_item.dart';
import 'package:maxler_player/core/utils/extention/rtl_context_extension.dart';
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
    final isRtl = context.isRtl;

    final isMediaAction = item.route == AppRoutes.openLocalMedia ||
        item.route == AppRoutes.playMediaLink;

    return Container(
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: isMediaAction
              ? appColors.primaryGold.withValues(alpha: 0.25)
              : appColors.outline.withValues(alpha: 0.15),
          width: 1,
        ),
        boxShadow: isMediaAction
            ? [
                BoxShadow(
                  color: appColors.primaryGold.withValues(alpha: 0.05),
                  blurRadius: 12,
                  spreadRadius: 1,
                ),
              ]
            : null,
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
                if (isMediaAction)
                  _MoreItemAnimatedEmblem(
                    icon: item.icon,
                    appColors: appColors,
                  )
                else
                  Container(
                    width: 48.r,
                    height: 48.r,
                    decoration: BoxDecoration(
                      color: appColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(14.r),
                      border: Border.all(
                        color: appColors.outline.withValues(alpha: 0.15),
                        width: 1,
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        item.icon,
                        color: appColors.textPrimary,
                        size: 24.sp,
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
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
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
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: Icon(
                    isRtl ? Icons.chevron_left_rounded : Icons.chevron_right_rounded,
                    color: isMediaAction
                        ? appColors.primaryGold
                        : appColors.textSecondary.withValues(alpha: 0.6),
                    size: 22.sp,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MoreItemAnimatedEmblem extends StatefulWidget {
  final IconData icon;
  final AppThemeColors appColors;

  const _MoreItemAnimatedEmblem({
    required this.icon,
    required this.appColors,
  });

  @override
  State<_MoreItemAnimatedEmblem> createState() =>
      _MoreItemAnimatedEmblemState();
}

class _MoreItemAnimatedEmblemState extends State<_MoreItemAnimatedEmblem>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    _glowAnimation = Tween<double>(begin: 0.15, end: 0.45).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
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
        return Container(
          width: 48.r,
          height: 48.r,
          decoration: BoxDecoration(
            color: widget.appColors.primaryGold.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(
              color: widget.appColors.primaryGold.withValues(alpha: _glowAnimation.value),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: widget.appColors.primaryGold.withValues(alpha: _glowAnimation.value * 0.3),
                blurRadius: 8,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Center(
            child: Icon(
              widget.icon,
              color: widget.appColors.primaryGold,
              size: 24.sp,
            ),
          ),
        );
      },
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
