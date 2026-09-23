import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/constants/app_assets.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/on_board/widgets/on_boarding_indicator.dart';
import 'package:maxler_player/features/on_board/widgets/on_boarding_next_button.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class OnBoardingTwo extends StatelessWidget {
  final VoidCallback? onNext;
  final VoidCallback? onBack;
  final VoidCallback? onSkip;
  final int currentPage;

  const OnBoardingTwo({
    super.key,
    this.onNext,
    this.onBack,
    this.onSkip,
    this.currentPage = 1,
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
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 16),
            _topBar(
              context: context,
              appColors: appColors,
              onSkip: onSkip,
              onBack: onBack,
            ),
            const SizedBox(height: 8),
            Expanded(
              child: Padding(
                padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
                child: SizedBox(
                  width: double.infinity,
                  height: 400.h,
                  child: Image.asset(
                    AppAssets.onBoardingImg2,
                    fit: BoxFit.fill,
                    filterQuality: FilterQuality.high,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            _badge(context: context, appColors: appColors),
            const SizedBox(height: 12),
            _onBoardingTextContent(context: context, appColors: appColors),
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
                  _backButtomButton(appColors: appColors, onPressed: onBack),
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

Widget _topBar({
  required BuildContext context,
  required AppThemeColors appColors,
  VoidCallback? onSkip,
  VoidCallback? onBack,
}) {
  return Padding(
    padding: EdgeInsetsDirectional.symmetric(horizontal: 24.w),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _circularIconButton(
          icon: Icons.arrow_back_rounded,
          appColors: appColors,
          onPressed: onBack,
        ),
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onSkip,
            borderRadius: BorderRadius.circular(4),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              child: Text(
                context.l10n.skip,
                style: TextStyle(
                  color: appColors.textSecondary,
                  fontSize: 16.sp,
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

Widget _circularIconButton({
  required IconData icon,
  required AppThemeColors appColors,
  VoidCallback? onPressed,
}) {
  return Container(
    width: 44.w,
    height: 44.h,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(
        color: appColors.outline.withValues(alpha: 0.3),
        width: 1,
      ),
      color: appColors.surfaceContainerHighest.withValues(alpha: 0.5),
    ),
    child: Material(
      color: Colors.transparent,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onPressed,
        customBorder: const CircleBorder(),
        child: Center(
          child: Icon(
            icon,
            color: appColors.textPrimary,
            size: 20.sp,
          ),
        ),
      ),
    ),
  );
}

Widget _badge({required BuildContext context, required AppThemeColors appColors}) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
    decoration: BoxDecoration(
      color: appColors.surfaceContainerHighest.withValues(alpha: 0.6),
      borderRadius: BorderRadius.circular(50.r),
      border: Border.all(
        color: appColors.primaryGold.withValues(alpha: 0.3),
        width: 1,
      ),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.circle,
          size: 8.sp,
          color: appColors.primaryGold,
        ),
        SizedBox(width: 8.w),
        Text(
          context.l10n.onboarding2Badge,
          style: TextStyle(
            color: appColors.primaryGold,
            fontSize: 12.sp,
            fontWeight: AppFontWeight.bold,
            letterSpacing: 1.2,
            decoration: TextDecoration.none,
          ),
        ),
      ],
    ),
  );
}

Widget _onBoardingTextContent({
  required BuildContext context,
  required AppThemeColors appColors,
}) {
  return Padding(
    padding: EdgeInsetsDirectional.symmetric(horizontal: 24.w),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          context.l10n.onboarding2Title,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: appColors.textPrimary,
            fontSize: 28.sp,
            fontWeight: AppFontWeight.bold,
            height: 1.2,
            letterSpacing: -0.5,
            decoration: TextDecoration.none,
          ),
        ),
        SizedBox(height: 10.h),
        Text(
          context.l10n.onboarding2Subtitle,
          textAlign: TextAlign.center,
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

Widget _backButtomButton({
  required AppThemeColors appColors,
  VoidCallback? onPressed,
}) {
  return Container(
    width: 56.w,
    height: 56.h,
    decoration: BoxDecoration(
      shape: BoxShape.rectangle,
      borderRadius: BorderRadius.circular(16.r),
      border: Border.all(
        color: appColors.outline.withValues(alpha: 0.3),
        width: 1,
      ),
      color: appColors.surfaceContainerHighest.withValues(alpha: 0.5),
    ),
    child: Material(
      color: Colors.transparent,
      shape: const RoundedRectangleBorder(),
      child: InkWell(
        onTap: onPressed,
        customBorder: const RoundedRectangleBorder(),
        child: Center(
          child: Icon(
            Icons.arrow_back_rounded,
            color: appColors.textPrimary,
            size: 24.sp,
          ),
        ),
      ),
    ),
  );
}
