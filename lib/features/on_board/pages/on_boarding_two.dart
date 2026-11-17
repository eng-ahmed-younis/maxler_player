import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/rtl_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/on_board/widgets/on_boarding_indicator.dart';
import 'package:maxler_player/features/on_board/widgets/on_boarding_next_button.dart';
import 'package:maxler_player/features/on_board/widgets/video_player_illustration.dart';

class OnBoardingTwo extends StatelessWidget {
  const OnBoardingTwo({
    super.key,
    this.onNext,
    this.onBack,
    this.onSkip,
    this.currentPage = 1,
  });

  final VoidCallback? onNext;
  final VoidCallback? onBack;
  final VoidCallback? onSkip;
  final int currentPage;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final l10n = context.currentLocalizations;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            colors.surfaceContainerLow,
            colors.surfaceContainerLowest,
            Colors.black,
          ],
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 16),
            Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 24.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _BackButton(
                    colors: colors,
                    onPressed: onBack,
                    circular: true,
                  ),
                  TextButton(
                    onPressed: onSkip,
                    style: TextButton.styleFrom(
                      foregroundColor: colors.textSecondary,
                      textStyle: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    child: Text(l10n.skip),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // Replaces Image.asset(AppAssets.onBoardingImg2).
            Expanded(
              child: Padding(
                padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
                child: const SizedBox(
                  width: double.infinity,
                  child: VideoPlayerIllustration(),
                ),
              ),
            ),

            const SizedBox(height: 12),
            _VideoBadge(
              label: l10n.onboarding2Badge,
              colors: colors,
            ),
            const SizedBox(height: 12),
            Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 24.w),
              child: Column(
                children: [
                  Text(
                    l10n.onboarding2Title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: colors.textPrimary,
                      fontSize: 28.sp,
                      fontWeight: FontWeight.w700,
                      height: 1.2,
                      letterSpacing: -0.5,
                      decoration: TextDecoration.none,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    l10n.onboarding2Subtitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: colors.textSecondary,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w400,
                      height: 1.4,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            OnboardingIndicator(
              currentPage: currentPage,
              pageCount: 3,
            ),
            const SizedBox(height: 20),
            Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 24.w),
              child: Row(
                children: [
                  _BackButton(colors: colors, onPressed: onBack),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: OnboardingNextButton(
                      onPressed: onNext ?? () {},
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _VideoBadge extends StatelessWidget {
  const _VideoBadge({
    required this.label,
    required this.colors,
  });

  final String label;
  final AppThemeColors colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsetsDirectional.symmetric(horizontal: 24.w),
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(50.r),
        border: Border.all(
          color: colors.primaryGold.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.circle, size: 8.sp, color: colors.primaryGold),
          SizedBox(width: 8.w),
          Flexible(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colors.primaryGold,
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2,
                decoration: TextDecoration.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BackButton extends StatelessWidget {
  const _BackButton({
    required this.colors,
    this.onPressed,
    this.circular = false,
  });

  final AppThemeColors colors;
  final VoidCallback? onPressed;
  final bool circular;

  @override
  Widget build(BuildContext context) {
    final size = circular ? 44.r : 56.r;
    final side = BorderSide(
      color: colors.outline.withValues(alpha: 0.3),
    );

    final OutlinedBorder shape = circular
        ? CircleBorder(side: side)
        : RoundedRectangleBorder(
      side: side,
      borderRadius: BorderRadius.circular(16.r),
    );

    return SizedBox.square(
      dimension: size,
      child: Material(
        color: colors.surfaceContainerHighest.withValues(alpha: 0.5),
        shape: shape,
        clipBehavior: Clip.antiAlias,
        child: IconButton(
          onPressed: onPressed,
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          padding: EdgeInsets.zero,
          icon: Icon(
            context.isRtl ? Icons.arrow_forward_rounded : Icons.arrow_back_rounded,
            size: circular ? 20.sp : 24.sp,
          ),
          color: colors.textPrimary,
        ),
      ),
    );
  }
}