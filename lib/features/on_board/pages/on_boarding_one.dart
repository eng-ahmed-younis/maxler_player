import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/constants/app_assets.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/on_board/widgets/offline_music_illustration.dart';
import 'package:maxler_player/features/on_board/widgets/on_boarding_indicator.dart';
import 'package:maxler_player/features/on_board/widgets/on_boarding_next_button.dart';

class OnBoardingOne extends StatelessWidget {
  const OnBoardingOne({
    super.key,
    this.onNext,
    this.onSkip,
    this.currentPage = 0,
  });

  final VoidCallback? onNext;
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
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 16),
            _Header(onSkip: onSkip),
            const SizedBox(height: 8),

            // Your existing widget replaces the onboarding PNG.
            const Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: OfflineMusicIllustration(),
              ),
            ),

            const SizedBox(height: 16),
            Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text: l10n.onboarding1Title1),
                        TextSpan(
                          text: l10n.onboarding1Title2,
                          style: TextStyle(color: colors.primaryGold),
                        ),
                      ],
                    ),
                    style: TextStyle(
                      color: colors.textPrimary,
                      fontSize: 28.sp,
                      fontWeight: FontWeight.w700,
                      height: 1.2,
                      letterSpacing: -0.5,
                      decoration: TextDecoration.none,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    l10n.onboarding1Subtitle,
                    style: TextStyle(
                      color: colors.textSecondary,
                      fontSize: 13.sp,
                      height: 1.4,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: OnboardingIndicator(currentPage: currentPage),
            ),
            const SizedBox(height: 24),
            Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 24.w),
              child: OnboardingNextButton(onPressed: onNext ?? () {}),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({this.onSkip});

  final VoidCallback? onSkip;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Padding(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 24.w),
      child: Row(
        children: [
          Image.asset(
            AppAssets.soundWave,
            width: 48.w,
            height: 48.h,
            fit: BoxFit.contain,
            filterQuality: FilterQuality.high,
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '${context.currentLocalizations.brandNameMain}\n',
                    style: TextStyle(
                      color: colors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  TextSpan(
                    text: context.currentLocalizations.brandNameSub,
                    style: TextStyle(
                      color: colors.primaryGold,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              style: const TextStyle(
                letterSpacing: 1,
                height: 1.1,
                decoration: TextDecoration.none,
              ),
            ),
          ),
          TextButton(
            onPressed: onSkip,
            style: TextButton.styleFrom(
              foregroundColor: colors.textSecondary,
              textStyle: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            child: Text(context.currentLocalizations.skip),
          ),
        ],
      ),
    );
  }
}