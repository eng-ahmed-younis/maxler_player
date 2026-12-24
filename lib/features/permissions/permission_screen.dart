import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/constants/app_assets.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/service/permission/api/permission_manager.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/theme/system/app_system_bar_style.dart';
import 'package:maxler_player/core/utils/app_side_effect.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/widgets/fade_slide_in.dart';
import 'package:maxler_player/features/permissions/bloc/permission_bloc.dart';
import 'package:maxler_player/features/permissions/widgets/on_device_privacy_illustration.dart';

class PermissionScreen extends StatelessWidget {
  const PermissionScreen({super.key});

  void _onStateChanged(BuildContext context, PermissionState state) {
    if (state.effect == AppSideEffect.navigate) {
      switch (state.navigation) {
        case PermissionNavigation.navigateToHome:
          context.go(AppRoutes.home);
          break;
        case PermissionNavigation.openSettings:
          serviceLocator<PermissionManager>().openAppSettings();
          break;
        case PermissionNavigation.none:
          break;
      }
    } else if (state.effect == AppSideEffect.openSettings) {
      serviceLocator<PermissionManager>().openAppSettings();
    }
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppSystemBarStyle.styleFor(context),
      child: BlocListener<PermissionBloc, PermissionState>(
        listenWhen: (previous, current) => previous.effectId != current.effectId,
        listener: (context, state) {
          _onStateChanged(context, state);
        },
        child: Scaffold(
          backgroundColor: appColors.surface,
          body: SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 16),
                  FadeSlideIn(
                    delay: const Duration(milliseconds: 50),
                    offset: const Offset(0, -0.1),
                    child: _buildHeader(context, appColors),
                  ),
                  FadeSlideIn(
                    delay: const Duration(milliseconds: 150),
                    child: _buildBannerImage(),
                  ),
                  FadeSlideIn(
                    delay: const Duration(milliseconds: 250),
                    child: _buildTitleAndDescription(context, appColors),
                  ),
                  SizedBox(height: 24.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Column(
                      children: [
                        FadeSlideIn(
                          delay: const Duration(milliseconds: 350),
                          child: _buildFeatureCard(
                            appColors: appColors,
                            icon: Icons.folder_shared_outlined,
                            title: context.currentLocalizations.permissionFeature1Title,
                            subtitle: context.currentLocalizations.permissionFeature1Subtitle,
                            trailingIcon: Icons.check_circle_outline,
                          ),
                        ),
                        SizedBox(height: 12.h),
                        FadeSlideIn(
                          delay: const Duration(milliseconds: 450),
                          child: _buildFeatureCard(
                            appColors: appColors,
                            icon: Icons.speed_rounded,
                            title: context.currentLocalizations.permissionFeature2Title,
                            subtitle: context.currentLocalizations.permissionFeature2Subtitle,
                            trailingIcon: Icons.auto_awesome,
                          ),
                        ),
                        SizedBox(height: 12.h),
                        FadeSlideIn(
                          delay: const Duration(milliseconds: 550),
                          child: _buildFeatureCard(
                            appColors: appColors,
                            icon: Icons.verified_user_outlined,
                            title: context.currentLocalizations.permissionFeature3Title,
                            subtitle: context.currentLocalizations.permissionFeature3Subtitle,
                            trailingIcon: Icons.shield_outlined,
                          ),
                        ),
                        SizedBox(height: 24.h),
                        FadeSlideIn(
                          delay: const Duration(milliseconds: 650),
                          child: _buildInfoBanner(context, appColors),
                        ),
                        SizedBox(height: 24.h),
                        FadeSlideIn(
                          delay: const Duration(milliseconds: 750),
                          child: _AnimatedAllowButton(appColors: appColors),
                        ),
                        SizedBox(height: 16.h),
                        FadeSlideIn(
                          delay: const Duration(milliseconds: 850),
                          child: _buildContinueWithoutPermission(context, appColors),
                        ),
                        SizedBox(height: 32.h),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, AppThemeColors appColors) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(6.r),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: appColors.primaryGold.withValues(alpha: 0.5),
                    width: 1.5,
                  ),
                  color: appColors.primaryGold.withValues(alpha: 0.1),
                ),
                child: Image.asset(
                  AppAssets.appIconTransparent,
                  width: 32.w,
                  height: 32.w,
                  color: appColors.primaryGold,
                ),
              ),
              SizedBox(width: 12.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.currentLocalizations.permissionAppTitle,
                    style: TextStyle(
                      color: appColors.primaryGold,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.2,
                    ),
                  ),
                  Text(
                    context.currentLocalizations.permissionAppSubtitle,
                    style: TextStyle(
                      color: appColors.textSecondary,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                context.read<PermissionBloc>().add(const PermissionEvent.skipPermission());
              },
              borderRadius: BorderRadius.circular(50.r),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50.r),
                  border: Border.all(
                    color: appColors.outline.withValues(alpha: 0.2),
                    width: 1,
                  ),
                ),
                child: Text(
                  context.currentLocalizations.skipForNow,
                  style: TextStyle(
                    color: appColors.textSecondary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBannerImage() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: const OnDevicePrivacyIllustration(),
    );
  }

  Widget _buildTitleAndDescription(BuildContext context, AppThemeColors appColors) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        children: [
          SizedBox(height: 8.h),
          Text(
            context.currentLocalizations.permissionTitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: appColors.textPrimary,
              fontSize: 28.sp,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.5,
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            context.currentLocalizations.permissionSubtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: appColors.textSecondary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard({
    required AppThemeColors appColors,
    required IconData icon,
    required String title,
    required String subtitle,
    required IconData trailingIcon,
  }) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: appColors.outline.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(10.r),
            decoration: BoxDecoration(
              color: appColors.surfaceContainer,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: appColors.primaryGold.withValues(alpha: 0.2),
                width: 1,
              ),
            ),
            child: Icon(
              icon,
              color: appColors.primaryGold,
              size: 22.sp,
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: appColors.textPrimary,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: appColors.textSecondary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoBanner(BuildContext context, AppThemeColors appColors) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: appColors.outline.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline_rounded,
            color: appColors.primaryGold,
            size: 18.sp,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: TextStyle(
                  color: appColors.textSecondary,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  height: 1.4,
                ),
                children: [
                  TextSpan(
                    text: context.currentLocalizations.permissionInfoPrefix,
                  ),
                  TextSpan(
                    text: context.currentLocalizations.permissionInfoHighlight,
                    style: TextStyle(
                      color: appColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const TextSpan(text: '.'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContinueWithoutPermission(BuildContext context, AppThemeColors appColors) {
    return GestureDetector(
      onTap: () {
        context.read<PermissionBloc>().add(const PermissionEvent.skipPermission());
      },
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        child: Text(
          context.currentLocalizations.continueWithoutPermission,
          style: TextStyle(
            color: appColors.textSecondary,
            fontSize: 13.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _AnimatedAllowButton extends StatefulWidget {
  final AppThemeColors appColors;

  const _AnimatedAllowButton({required this.appColors});

  @override
  State<_AnimatedAllowButton> createState() => _AnimatedAllowButtonState();
}

class _AnimatedAllowButtonState extends State<_AnimatedAllowButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.025).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _glowAnimation = Tween<double>(begin: 0.2, end: 0.45).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Container(
            width: double.infinity,
            height: 56.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18.r),
              boxShadow: [
                BoxShadow(
                  color: widget.appColors.primaryGold.withValues(alpha: _glowAnimation.value),
                  blurRadius: 18,
                  spreadRadius: 1,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Material(
              color: widget.appColors.primaryGold,
              borderRadius: BorderRadius.circular(18.r),
              child: InkWell(
                onTap: () {
                  context.read<PermissionBloc>().add(const PermissionEvent.requestPermission());
                },
                borderRadius: BorderRadius.circular(18.r),
                child: Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.folder_open_rounded,
                        color: Colors.black,
                        size: 22.sp,
                      ),
                      SizedBox(width: 10.w),
                      Text(
                        context.currentLocalizations.allowMediaAccess,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
