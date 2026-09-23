import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/theme/maxler_typography.dart';

class HomeScanningBanner extends StatefulWidget {
  final AppThemeColors appColors;

  const HomeScanningBanner({
    super.key,
    required this.appColors,
  });

  @override
  State<HomeScanningBanner> createState() => _HomeScanningBannerState();
}

class _HomeScanningBannerState extends State<HomeScanningBanner>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(
        parent: _pulseController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appColors = widget.appColors;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Container(
        decoration: BoxDecoration(
          color: appColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: appColors.primaryGold.withValues(alpha: 0.4),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: appColors.primaryGold.withValues(alpha: 0.15),
              blurRadius: 16,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(14.r),
              child: Row(
                children: [
                  AnimatedBuilder(
                    animation: _pulseAnimation,
                    builder: (context, child) {
                      return Container(
                        padding: EdgeInsets.all(10.r),
                        decoration: BoxDecoration(
                          color: appColors.primaryGold.withValues(
                              alpha: 0.15 * _pulseAnimation.value),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: appColors.primaryGold
                                .withValues(alpha: 0.5 * _pulseAnimation.value),
                          ),
                        ),
                        child: child,
                      );
                    },
                    child: Icon(
                      Icons.radar_rounded,
                      color: appColors.primaryGold,
                      size: 22.sp,
                    ),
                  ),
                  SizedBox(width: 14.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Scanning Device Media...',
                              style: MaxlerTypography.bodyRegular14(
                                      appColors.textPrimary)
                                  .copyWith(
                                fontWeight: AppFontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 8.w),
                            SizedBox(
                              width: 12.r,
                              height: 12.r,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: appColors.primaryGold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 3.h),
                        Text(
                          'Indexing local FLAC, DSD, audio tracks & 4K video files',
                          style: MaxlerTypography.labelMedium11(
                              appColors.textSecondary),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            ClipRRect(
              borderRadius:
                  BorderRadius.vertical(bottom: Radius.circular(16.r)),
              child: LinearProgressIndicator(
                minHeight: 3.h,
                backgroundColor: appColors.surfaceContainerHigh,
                color: appColors.primaryGold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
