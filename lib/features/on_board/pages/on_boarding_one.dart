import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/constants/app_assets.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/on_board/widgets/on_boarding_indicator.dart';
import 'package:maxler_player/features/on_board/widgets/on_boarding_next_button.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class OnBoardingOne extends StatelessWidget {
  final VoidCallback? onNext;
  final VoidCallback? onSkip;
  final int currentPage;

  const OnBoardingOne({
    super.key,
    this.onNext,
    this.onSkip,
    this.currentPage = 0,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            appColors.surfaceContainerLow,
            appColors.surfaceContainerLowest,
            Colors.black,
          ],
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            _topBarBannerAndActions(
              context: context,
              appColors: appColors,
              onPressed: onSkip,
            ),
            const SizedBox(height: 8),
            Expanded(
              child: SizedBox(
                width: double.infinity,
                child: Image.asset(
                  AppAssets.onBoardingImg1,
                  fit: BoxFit.cover,
                  filterQuality: FilterQuality.high,
                ),
              ),
            ),
            const SizedBox(height: 16),
            _onBoardingTextContent(context: context, appColors: appColors),
            const SizedBox(height: 16),
            OnboardingIndicator(
              currentPage: currentPage,
            ),
            const SizedBox(height: 24),
            Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 24.w),
              child: OnboardingNextButton(
                onPressed: onNext ?? () {},
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

Widget _onBoardingTextContent({
  required BuildContext context,
  required AppThemeColors appColors,
}) {
  return Padding(
    padding: EdgeInsetsDirectional.symmetric(horizontal: 24.w),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: context.l10n.onboarding1Title1,
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 28.sp,
                  fontWeight: AppFontWeight.bold,
                  height: 1.2,
                  letterSpacing: -0.5,
                  decoration: TextDecoration.none,
                ),
              ),
              TextSpan(
                text: context.l10n.onboarding1Title2,
                style: TextStyle(
                  color: appColors.primaryGold,
                  fontSize: 28.sp,
                  fontWeight: AppFontWeight.bold,
                  height: 1.2,
                  letterSpacing: -0.5,
                  decoration: TextDecoration.none,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 12.h),
        Text(
          context.l10n.onboarding1Subtitle,
          style: TextStyle(
            color: appColors.textSecondary,
            fontSize: 13.sp,
            fontWeight: AppFontWeight.regular,
            height: 1.4,
            decoration: TextDecoration.none,
          ),
        ),
      ],
    ),
  );
}

Widget _topBarBannerAndActions({
  required BuildContext context,
  required AppThemeColors appColors,
  VoidCallback? onPressed,
}) {
  return Padding(
    padding: const EdgeInsetsDirectional.symmetric(horizontal: 24.0, vertical: 8.0),
    child: Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _logoWithAppame(appColors: appColors),
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(4),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 8.0,
                vertical: 4.0,
              ),
              child: Text(
                context.l10n.skip,
                style: TextStyle(
                  color: appColors.textSecondary,
                  fontSize: 18.sp,
                  fontWeight: AppFontWeight.semiBold,
                  decoration: TextDecoration.none,
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _logoWithAppame({required AppThemeColors appColors}) {
  return Row(
    mainAxisSize: MainAxisSize.min,
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      SizedBox(
        width: 48.w,
        height: 48.h,
        child: Image.asset(
          AppAssets.soundWave,
          fit: BoxFit.contain,
          filterQuality: FilterQuality.high,
        ),
      ),
      const SizedBox(width: 4),
      RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: 'MAXLER ',
              style: TextStyle(
                color: appColors.textPrimary,
                fontSize: 14,
                fontWeight: AppFontWeight.bold,
                decoration: TextDecoration.none,
                letterSpacing: 1.0,
                height: 1.0,
              ),
            ),
            TextSpan(
              text: '\n Player',
              style: TextStyle(
                color: appColors.primaryGold,
                fontSize: 12,
                fontWeight: AppFontWeight.semiBold,
                decoration: TextDecoration.none,
                letterSpacing: 1.0,
                height: 1.1,
              ),
            ),
          ],
        ),
      ),
    ],
  );
}
