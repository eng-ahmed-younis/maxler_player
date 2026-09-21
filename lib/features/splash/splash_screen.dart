import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/constants/app_assets.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/theme/system/app_system_bar_style.dart';
import 'package:maxler_player/core/utils/app_side_effect.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/features/splash/bloc/splash_bloc.dart';
import 'package:maxler_player/features/splash/bloc/splash_event.dart';
import 'package:maxler_player/features/splash/bloc/splash_state.dart';

import '../../core/service/navigation/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    // Pre-warm local media scanning in background while splash animation plays
    serviceLocator<HomeBloc>().add(const LoadHomeMediaEvent());

    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 1))
          ..forward().then((_) {
            if (mounted) {
              context.read<SplashBloc>().add(const CheckBoardStateEvent());
            }
          });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onStateChanged(BuildContext context, SplashState state) {
    if (state.effect == AppSideEffect.navigate) {
      switch (state.navigation) {
        case SplashNavigation.navigateToHome:
          context.go(AppRoutes.home);
          break;
        case SplashNavigation.navigateToPermission:
          context.go(AppRoutes.permissions);
          break;
        case SplashNavigation.navigateToOnBoarding:
          context.go(AppRoutes.onboarding);
          break;
        case SplashNavigation.none:
          break;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Directionality(
      textDirection: TextDirection.ltr,
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: AppSystemBarStyle.styleFor(context),
        child: BlocListener<SplashBloc, SplashState>(
          listenWhen: (previous, current) => previous.effectId != current.effectId,
          listener: _onStateChanged,
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomLeft,
                  colors: [
                    appColors.gradientStart,
                    appColors.gradientMid,
                    appColors.gradientEnd,
                  ],
                ),
              ),
              child: SafeArea(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildLogo(appColors),
                      const SizedBox(height: 28),
                      _buildLoading(
                        controller: _controller,
                        appColors: appColors,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Widget _buildLogo(AppThemeColors appColors) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      SizedBox(
        width: 150,
        height: 150,
        child: Image.asset(
          AppAssets.appIcon,
          fit: BoxFit.contain,
          filterQuality: FilterQuality.high,
        ),
      ),
      const SizedBox(height: 12),
      RichText(
        textDirection: TextDirection.ltr,
        text: TextSpan(
          children: [
            TextSpan(
              text: 'Maxler ',
              style: TextStyle(
                color: appColors.textPrimary,
                fontSize: 32,
                fontWeight: FontWeight.w700,
                decoration: TextDecoration.none,
              ),
            ),
            TextSpan(
              text: 'Player',
              style: TextStyle(
                color: appColors.primaryGold,
                fontSize: 28,
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.none,
              ),
            ),
          ],
        ),
      ),
    ],
  );
}

Widget _buildLoading({
  required AnimationController controller,
  required AppThemeColors appColors,
}) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      SizedBox(
        width: 140,
        height: 2.5,
        child: AnimatedBuilder(
          animation: controller,
          builder: (context, child) {
            return LinearProgressIndicator(
              value: controller.value,
              minHeight: 2.5,
              color: appColors.goldAccent,
              backgroundColor: appColors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(50),
            );
          },
        ),
      ),
      const SizedBox(height: 16),
      Text(
        'LOADING...',
        style: TextStyle(
          color: appColors.textSecondary,
          fontSize: 16,
          fontWeight: FontWeight.w400,
          letterSpacing: 1.5,
          decoration: TextDecoration.none,
        ),
      ),
    ],
  );
}
