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
                onSkip: onSkip,
              ),
              SizedBox(height: 26.h),
              _ShieldLogoWidget(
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
  VoidCallback? onSkip,
}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      _BackButton(
        colors: appColors,
        onPressed: onBack,
        circular: true,
      ),
      TextButton(
        onPressed: onSkip,
        style: TextButton.styleFrom(
          foregroundColor: appColors.textSecondary,
          textStyle: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        child: Text(context.currentLocalizations.skip),
      ),
    ],
  );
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
    final side = BorderSide(
      color: colors.outline.withValues(alpha: 0.3),
    );

    return SizedBox.fromSize(
      size: Size(44.r, 44.r),
      child: Material(
        color: colors.surfaceContainerHighest.withValues(alpha: 0.5),
        shape: RoundedRectangleBorder(
          side: side,
          borderRadius: BorderRadius.circular(16.r),
        ),
        clipBehavior: Clip.antiAlias,
        child: IconButton(
          onPressed: onPressed,
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          padding: EdgeInsets.zero,
          icon: Icon(
            Icons.arrow_back_rounded,
            size: circular ? 20.sp : 24.sp,
          ),
          color: colors.textPrimary,
        ),
      ),
    );
  }
}

class _ShieldLogoWidget extends StatefulWidget {
  const _ShieldLogoWidget({required this.appColors});

  final AppThemeColors appColors;

  @override
  State<_ShieldLogoWidget> createState() => _ShieldLogoWidgetState();
}

class _ShieldLogoWidgetState extends State<_ShieldLogoWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: Tween<double>(begin: 0.95, end: 1.06).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
      ),
      child: Container(
        width: 92.w,
        height: 92.w,
        decoration: BoxDecoration(
          color: widget.appColors.surfaceContainerHighest.withValues(alpha: 0.28),
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(
            color: widget.appColors.primaryGold.withValues(alpha: 0.5),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: widget.appColors.primaryGold.withValues(alpha: 0.3),
              blurRadius: 20,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(
              Icons.verified_user_rounded,
              size: 46.sp,
              color: widget.appColors.primaryGold,
            ),
            PositionedDirectional(
              bottom: 7.w,
              end: 7.w,
              child: Container(
                width: 25.w,
                height: 25.w,
                decoration: BoxDecoration(
                  color: widget.appColors.surface,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: widget.appColors.primaryGold,
                    width: 1,
                  ),
                ),
                child: Center(
                  child: Icon(
                    Icons.lock_rounded,
                    size: 13.sp,
                    color: widget.appColors.primaryGold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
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
