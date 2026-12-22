import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/constants/app_assets.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';

class AboutHeaderSection extends StatefulWidget {
  final AppThemeColors appColors;
  final String appName;
  final String version;
  final String buildNumber;
  final bool isCheckingUpdate;
  final String? updateStatus;
  final VoidCallback onCheckUpdate;

  const AboutHeaderSection({
    super.key,
    required this.appColors,
    required this.appName,
    required this.version,
    required this.buildNumber,
    required this.isCheckingUpdate,
    this.updateStatus,
    required this.onCheckUpdate,
  });

  @override
  State<AboutHeaderSection> createState() => _AboutHeaderSectionState();
}

class _AboutHeaderSectionState extends State<AboutHeaderSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.25, end: 0.7).animate(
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

    return Column(
      children: [
        SizedBox(height: 16.h),

        // Glowing Animated Logo Container
        AnimatedBuilder(
          animation: _pulseAnimation,
          builder: (context, child) {
            return Container(
              width: 116.w,
              height: 116.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(32.r),
                boxShadow: [
                  BoxShadow(
                    color: appColors.primaryGold.withValues(alpha: _pulseAnimation.value * 0.45),
                    blurRadius: 32,
                    spreadRadius: 3,
                  ),
                ],
              ),
              child: child,
            );
          },
          child: Container(
            decoration: BoxDecoration(
              color: appColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(32.r),
              border: Border.all(
                color: appColors.primaryGold.withValues(alpha: 0.7),
                width: 2,
              ),
              image: DecorationImage(
                image: AssetImage(AppAssets.appIcon),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),

        SizedBox(height: 24.h),

        // App Name
        Text(
          widget.appName,
          style: TextStyle(
            color: appColors.textPrimary,
            fontSize: 30.sp,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.8,
          ),
        ),

        SizedBox(height: 12.h),

        // Engine Status & Acoustic Badge
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: appColors.primaryGold.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(
              color: appColors.primaryGold.withValues(alpha: 0.35),
              width: 1.2,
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
                  boxShadow: [
                    BoxShadow(
                      color: appColors.primaryGold,
                      blurRadius: 8,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 10.w),
              Text(
                context.currentLocalizations.pureAcousticEngine,
                style: TextStyle(
                  color: appColors.primaryGold,
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.0,
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 18.h),

        // Version & Build Badge Row + Check Updates button
        Wrap(
          spacing: 12.w,
          runSpacing: 10.h,
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: appColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(14.r),
                border: Border.all(
                  color: appColors.outline.withValues(alpha: 0.2),
                ),
              ),
              child: Text(
                '${context.currentLocalizations.versionInfo(widget.version)} (${widget.buildNumber})',
                style: TextStyle(
                  color: appColors.textSecondary,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            InkWell(
              onTap: widget.isCheckingUpdate ? null : widget.onCheckUpdate,
              borderRadius: BorderRadius.circular(14.r),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: appColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(
                    color: appColors.primaryGold.withValues(alpha: 0.4),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (widget.isCheckingUpdate) ...[
                      SizedBox(
                        width: 14.r,
                        height: 14.r,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: appColors.primaryGold,
                        ),
                      ),
                      SizedBox(width: 8.w),
                    ] else ...[
                      Icon(
                        Icons.sync_rounded,
                        color: appColors.primaryGold,
                        size: 15.sp,
                      ),
                      SizedBox(width: 6.w),
                    ],
                    Text(
                      widget.isCheckingUpdate
                          ? context.currentLocalizations.checkingUpdates
                          : context.currentLocalizations.checkForUpdates,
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
          ],
        ),

        if (widget.updateStatus != null) ...[
          SizedBox(height: 14.h),
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
            decoration: BoxDecoration(
              color: appColors.success.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: appColors.success.withValues(alpha: 0.4),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.check_circle_rounded,
                  color: appColors.success,
                  size: 16.sp,
                ),
                SizedBox(width: 8.w),
                Flexible(
                  child: Text(
                    widget.updateStatus!,
                    style: TextStyle(
                      color: appColors.textPrimary,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
