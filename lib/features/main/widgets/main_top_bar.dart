import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/profile/bloc/profile_bloc.dart';
import 'package:maxler_player/features/profile/bloc/profile_event.dart';
import 'package:maxler_player/features/profile/bloc/profile_state.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class MainTopBar extends StatelessWidget {
  final String? title;
  final VoidCallback? onProfilePressed;
  final VoidCallback? onQuickActionsPressed;

  const MainTopBar({
    super.key,
    this.title,
    this.onProfilePressed,
    this.onQuickActionsPressed,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final displayTitle = title ?? context.l10n.homeTitle;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _buildAppLogoEmblem(appColors),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  context.l10n.maxlerBrandSubtitle,
                  style: TextStyle(
                    color: appColors.primaryGold,
                    fontSize: 11.sp,
                    fontWeight: AppFontWeight.extraBold,
                    letterSpacing: 0.8,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  displayTitle,
                  style: TextStyle(
                    color: appColors.textPrimary,
                    fontSize: 24.sp,
                    fontWeight: AppFontWeight.bold,
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
          ),
          if (onQuickActionsPressed != null) ...[
            Container(
              width: 42.r,
              height: 42.r,
              decoration: BoxDecoration(
                color: appColors.surfaceContainerLow,
                shape: BoxShape.circle,
                border: Border.all(
                  color: appColors.primaryGold.withValues(alpha: 0.35),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: appColors.primaryGold.withValues(alpha: 0.1),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                shape: const CircleBorder(),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: onQuickActionsPressed,
                  child: Center(
                    child: Icon(
                      Icons.widgets_rounded,
                      color: appColors.primaryGold,
                      size: 21.sp,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: 16.w),
          ],
          BlocProvider.value(
            value: serviceLocator<ProfileBloc>()..add(const ProfileEvent.loadProfile()),
            child: BlocBuilder<ProfileBloc, ProfileState>(
              builder: (context, state) {
                return _buildProfileAvatarButton(
                  appColors: appColors,
                  photoPath: state.userPhotoPath,
                  onTap: onProfilePressed,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppLogoEmblem(AppThemeColors appColors) {
    return Container(
      width: 44.r,
      height: 44.r,
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        shape: BoxShape.circle,
        border: Border.all(
          color: appColors.primaryGold.withValues(alpha: 0.35),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: appColors.primaryGold.withValues(alpha: 0.1),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Center(
        child: Icon(
          Icons.graphic_eq_rounded,
          color: appColors.primaryGold,
          size: 22.sp,
        ),
      ),
    );
  }

  Widget _buildProfileAvatarButton({
    required AppThemeColors appColors,
    required String? photoPath,
    VoidCallback? onTap,
  }) {
    return Container(
      width: 44.r,
      height: 44.r,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [
            appColors.primaryGold,
            appColors.primaryGold.withValues(alpha: 0.35),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: appColors.primaryGold.withValues(alpha: 0.25),
            blurRadius: 12,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(2.r),
        child: Material(
          color: appColors.surfaceContainerLow,
          shape: const CircleBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Center(
              child: _buildAvatarIconOrImage(appColors, photoPath),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAvatarIconOrImage(AppThemeColors appColors, String? photoPath) {
    if (photoPath != null && photoPath.isNotEmpty) {
      if (photoPath.startsWith('preset_')) {
        IconData iconData;
        switch (photoPath) {
          case 'preset_vinyl':
            iconData = Icons.album_rounded;
            break;
          case 'preset_tube':
            iconData = Icons.radio_rounded;
            break;
          case 'preset_mic':
            iconData = Icons.mic_rounded;
            break;
          case 'preset_cassette':
            iconData = Icons.graphic_eq_rounded;
            break;
          case 'preset_wave':
            iconData = Icons.equalizer_rounded;
            break;
          default:
            iconData = Icons.headphones_rounded;
        }
        return Icon(
          iconData,
          color: appColors.primaryGold,
          size: 20.sp,
        );
      }

      final file = File(photoPath);
      if (file.existsSync()) {
        return Image.file(
          file,
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
        );
      }
    }

    return Icon(
      Icons.person_rounded,
      color: appColors.primaryGold,
      size: 22.sp,
    );
  }
}
