import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/constants/app_assets.dart';
import 'package:maxler_player/core/service/storage/storage_service.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/theme/system/app_system_bar_style.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

import '../../core/service/navigation/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, required this._storageService});

  final StorageService _storageService;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  StorageService get _storageService => widget._storageService;

  @override
  void initState() {
    super.initState();

    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 2))
          ..forward().then((_) async {
            final hasCompleted = await _storageService.getHasCompletedOnboarding();
            // is widget still in trea after await is completed
            if (mounted) {
              if (hasCompleted) {
                context.go(AppRoutes.home);
              } else {
                context.go(AppRoutes.onboarding);
              }
            }
          });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Directionality(
      textDirection: TextDirection.ltr,
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: AppSystemBarStyle.dark,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomLeft,
                colors: [
                  Color(0xFF221E13),
                  Color(0xFF151411),
                  Color(0xFF0F0F0F),
                ],
              ),
            ),
            child: SafeArea(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildLogo(),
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
    );
  }
}

Widget _buildLogo() {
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
        text: const TextSpan(
          children: [
            TextSpan(
              text: 'Maxler ',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.w700,
                decoration: TextDecoration.none,
              ),
            ),
            TextSpan(
              text: 'Player',
              style: TextStyle(
                color: Color(0xFFE7E4E4),
                fontSize: 28,
                fontWeight: FontWeight.w400,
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
