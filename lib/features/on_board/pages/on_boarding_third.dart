import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/on_board/widgets/on_boarding_indicator.dart';
import 'package:maxler_player/features/on_board/widgets/on_boarding_next_button.dart';

class OnBoardingThird extends StatelessWidget {
  final VoidCallback? onNext;
  final VoidCallback? onBack;
  final VoidCallback? onSkip;
  final VoidCallback? onExploreDemo;
  final int currentPage;

  const OnBoardingThird({
    super.key,
    this.onNext,
    this.onBack,
    this.onSkip,
    this.onExploreDemo,
    this.currentPage = 2,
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
        child: SingleChildScrollView(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 16.h),
              _topBar(
                context: context,
                appColors: appColors,
                onBack: onBack,
              ),
              SizedBox(height: 26.h),
              _shieldLogo(
                appColors: appColors,
              ),
              SizedBox(height: 28.h),
              _titleAndSubtitle(
                context: context,
                appColors: appColors,
              ),
              SizedBox(height: 28.h),
              _featureCard(
                appColors: appColors,
                icon: Icons.tv_rounded,
                title: context.currentLocalizations.onboarding3Feature1Title,
                subtitle: context.currentLocalizations.onboarding3Feature1Subtitle,
              ),
              SizedBox(height: 12.h),
              _featureCard(
                appColors: appColors,
                icon: Icons.cloud_off_rounded,
                title: context.currentLocalizations.onboarding3Feature2Title,
                subtitle: context.currentLocalizations.onboarding3Feature2Subtitle,
              ),
              SizedBox(height: 12.h),
              _featureCard(
                appColors: appColors,
                icon: Icons.security_rounded,
                title: context.currentLocalizations.onboarding3Feature3Title,
                subtitle: context.currentLocalizations.onboarding3Feature3Subtitle,
              ),
              SizedBox(height: 24.h),
              OnboardingIndicator(
                currentPage: currentPage,
                pageCount: 3,
              ),
              SizedBox(height: 22.h),
              OnboardingNextButton(
                text: context.currentLocalizations.getStarted,
                onPressed: onNext ?? () {},
              ),
              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _topBar({
  required BuildContext context,
  required AppThemeColors appColors,
  VoidCallback? onBack,
}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      _circularIconButton(
        icon: Icons.arrow_back_ios_new_rounded,
        appColors: appColors,
        onPressed: onBack,
      ),
      Container(
        padding: EdgeInsetsDirectional.symmetric(
          horizontal: 16.w,
          vertical: 7.h,
        ),
        decoration: BoxDecoration(
          color: appColors.surfaceContainerHighest.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(50.r),
          border: Border.all(
            color: appColors.primaryGold.withValues(alpha: 0.35),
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
              context.currentLocalizations.onboarding3Step,
              style: TextStyle(
                color: appColors.textPrimary,
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.4,
                decoration: TextDecoration.none,
              ),
            ),
          ],
        ),
      ),
      Container(
        width: 44.w,
        height: 44.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: appColors.primaryGold.withValues(alpha: 0.45),
            width: 1,
          ),
          color: appColors.surfaceContainerHighest.withValues(alpha: 0.45),
        ),
        child: Center(
          child: Text(
            'MX',
            style: TextStyle(
              color: appColors.primaryGold,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              decoration: TextDecoration.none,
              letterSpacing: 1.4,
            ),
          ),
        ),
      ),
    ],
  );
}

Widget _circularIconButton({
  required IconData icon,
  required AppThemeColors appColors,
  VoidCallback? onPressed,
}) {
  return Container(
    width: 44.w,
    height: 44.w,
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

Widget _shieldLogo({
  required AppThemeColors appColors,
}) {
  return Container(
    width: 92.w,
    height: 92.w,
    decoration: BoxDecoration(
      color: appColors.surfaceContainerHighest.withValues(alpha: 0.28),
      borderRadius: BorderRadius.circular(24.r),
      border: Border.all(
        color: appColors.primaryGold.withValues(alpha: 0.4),
        width: 1.5,
      ),
    ),
    child: Stack(
      alignment: Alignment.center,
      children: [
        Icon(
          Icons.verified_user_rounded,
          size: 46.sp,
          color: appColors.primaryGold,
        ),
        PositionedDirectional(
          bottom: 7.w,
          end: 7.w,
          child: Container(
            width: 25.w,
            height: 25.w,
            decoration: BoxDecoration(
              color: appColors.surface,
              shape: BoxShape.circle,
              border: Border.all(
                color: appColors.primaryGold,
                width: 1,
              ),
            ),
            child: Center(
              child: Icon(
                Icons.lock_rounded,
                size: 13.sp,
                color: appColors.primaryGold,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _titleAndSubtitle({
  required BuildContext context,
  required AppThemeColors appColors,
}) {
  return Column(
    children: [
      Text(
        context.currentLocalizations.onboarding3Title,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: appColors.textPrimary,
          fontSize: 26.sp,
          fontWeight: FontWeight.w700,
          height: 1.12,
          letterSpacing: -0.4,
          decoration: TextDecoration.none,
        ),
      ),
      SizedBox(height: 10.h),
      Padding(
        padding: EdgeInsetsDirectional.symmetric(horizontal: 18.w),
        child: Text(
          context.currentLocalizations.onboarding3Subtitle,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: appColors.textSecondary,
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
            height: 1.45,
            decoration: TextDecoration.none,
          ),
        ),
      ),
    ],
  );
}

Widget _featureCard({
  required AppThemeColors appColors,
  required IconData icon,
  required String title,
  required String subtitle,
}) {
  return Container(
    width: double.infinity,
    padding: EdgeInsetsDirectional.symmetric(
      horizontal: 16.w,
      vertical: 16.h,
    ),
    decoration: BoxDecoration(
      color: appColors.surfaceContainerHighest.withValues(alpha: 0.35),
      borderRadius: BorderRadius.circular(18.r),
      border: Border.all(
        color: appColors.outline.withValues(alpha: 0.15),
        width: 1,
      ),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 48.w,
          height: 48.w,
          decoration: BoxDecoration(
            color: appColors.primaryGold.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: appColors.primaryGold.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Center(
            child: Icon(
              icon,
              color: appColors.primaryGold,
              size: 22.sp,
            ),
          ),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  height: 1.0,
                  decoration: TextDecoration.none,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                subtitle,
                style: TextStyle(
                  color: appColors.textSecondary,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  height: 1.2,
                  decoration: TextDecoration.none,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
