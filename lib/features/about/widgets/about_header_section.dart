import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/helpers/helpers.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/theme/maxler_typography.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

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
        verticalSpacing(16),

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
              image: const DecorationImage(
                image: AssetImage('assets/images/app_icon.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),

        verticalSpacing(24),

        // App Name
        Text(
          widget.appName,
          style: MaxlerTypography.displayBold28(appColors.textPrimary).copyWith(
            fontSize: 30.sp,
            fontWeight: AppFontWeight.extraBold,
            letterSpacing: 0.8,
          ),
        ),

        verticalSpacing(12),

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
              horizontalSpacing(10),
              Text(
                'PURE ACOUSTIC ENGINE • 32-BIT / 384kHz',
                style: MaxlerTypography.labelMedium11(appColors.primaryGold).copyWith(
                  fontWeight: AppFontWeight.extraBold,
                  letterSpacing: 1.0,
                ),
              ),
            ],
          ),
        ),

        verticalSpacing(18),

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
                '${context.l10n.versionInfo(widget.version)} (${widget.buildNumber})',
                style: MaxlerTypography.labelSemiBold13(appColors.textSecondary),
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
                      horizontalSpacing(8),
                    ] else ...[
                      Icon(
                        Icons.sync_rounded,
                        color: appColors.primaryGold,
                        size: 15.sp,
                      ),
                      horizontalSpacing(6),
                    ],
                    Text(
                      widget.isCheckingUpdate ? 'Checking Updates...' : 'Check for Updates',
                      style: MaxlerTypography.bodyRegular12(appColors.primaryGold).copyWith(
                        fontWeight: AppFontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),

        if (widget.updateStatus != null) ...[
          verticalSpacing(14),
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
                horizontalSpacing(8),
                Flexible(
                  child: Text(
                    widget.updateStatus!,
                    style: MaxlerTypography.labelSemiBold13(appColors.textPrimary),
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
