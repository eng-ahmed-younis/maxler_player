import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/app/cubit/app_cubit.dart';
import 'package:maxler_player/app/cubit/app_state.dart';
import 'package:maxler_player/core/l10n/enum/app_language.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section 1: Audio Engine & DSP
          _buildSectionHeader(
            context,
            appColors,
            title: 'AUDIO ENGINE & DSP',
            icon: Icons.graphic_eq_rounded,
          ),
          SizedBox(height: 10.h),
          _buildSettingsCard(
            appColors: appColors,
            child: Column(
              children: [
                _buildTile(
                  appColors: appColors,
                  icon: Icons.tune_rounded,
                  title: 'Precision 10-Band Graphic EQ',
                  subtitle: 'Custom frequency response & acoustic tone curves',
                  trailing: Icon(
                    Icons.chevron_right_rounded,
                    color: appColors.textSecondary,
                    size: 20.sp,
                  ),
                ),
                _buildDivider(appColors),
                _buildTile(
                  appColors: appColors,
                  icon: Icons.electric_bolt_rounded,
                  title: 'Bit-Perfect Direct Output',
                  subtitle: 'Bypass Android system mixer for native DAC rate',
                  trailing: Switch(
                    value: true,
                    onChanged: (val) {},
                    activeThumbColor: appColors.primaryGold,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20.h),

          // Section 2: Appearance & Localization
          _buildSectionHeader(
            context,
            appColors,
            title: 'APPEARANCE & LANGUAGE',
            icon: Icons.language_rounded,
          ),
          SizedBox(height: 10.h),
          BlocBuilder<AppCubit, AppState>(
            builder: (context, state) {
              return _buildSettingsCard(
                appColors: appColors,
                child: Column(
                  children: [
                    _buildTile(
                      appColors: appColors,
                      icon: Icons.translate_rounded,
                      title: 'App Language',
                      subtitle: state.language == AppLanguage.english
                          ? 'English'
                          : 'العربية (Arabic)',
                      trailing: DropdownButton<AppLanguage>(
                        value: state.language,
                        underline: const SizedBox.shrink(),
                        dropdownColor: appColors.surfaceContainerLow,
                        icon: Icon(
                          Icons.arrow_drop_down_rounded,
                          color: appColors.primaryGold,
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: AppLanguage.english,
                            child: Text(
                              'English',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                          DropdownMenuItem(
                            value: AppLanguage.arabic,
                            child: Text(
                              'العربية',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                        onChanged: (newLang) {
                          if (newLang != null) {
                            context.read<AppCubit>().setLanguage(newLang);
                          }
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          SizedBox(height: 20.h),

          // Section 3: Privacy & System Guarantees
          _buildSectionHeader(
            context,
            appColors,
            title: 'PRIVACY & SYSTEM GUARANTEES',
            icon: Icons.security_rounded,
          ),
          SizedBox(height: 10.h),
          _buildSettingsCard(
            appColors: appColors,
            child: Column(
              children: [
                _buildTile(
                  appColors: appColors,
                  icon: Icons.verified_user_outlined,
                  title: '100% Offline Sanctuary Guarantee',
                  subtitle: 'Zero telemetry, no background sync, no cloud accounts',
                  trailing: Icon(
                    Icons.check_circle_rounded,
                    color: appColors.primaryGold,
                    size: 20.sp,
                  ),
                ),
                _buildDivider(appColors),
                _buildTile(
                  appColors: appColors,
                  icon: Icons.info_outline_rounded,
                  title: 'About Maxler Player',
                  subtitle: 'Version 1.0.0 • Pure Acoustic Engine',
                  trailing: Icon(
                    Icons.chevron_right_rounded,
                    color: appColors.textSecondary,
                    size: 20.sp,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 32.h),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(
    BuildContext context,
    AppThemeColors appColors, {
    required String title,
    required IconData icon,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          color: appColors.primaryGold,
          size: 16.sp,
        ),
        SizedBox(width: 8.w),
        Text(
          title,
          style: TextStyle(
            color: appColors.primaryGold,
            fontSize: 11.sp,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.1,
          ),
        ),
      ],
    );
  }

  Widget _buildSettingsCard({
    required AppThemeColors appColors,
    required Widget child,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: appColors.outline.withValues(alpha: 0.12),
          width: 1,
        ),
      ),
      child: child,
    );
  }

  Widget _buildTile({
    required AppThemeColors appColors,
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget trailing,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      child: Row(
        children: [
          Container(
            width: 36.r,
            height: 36.r,
            decoration: BoxDecoration(
              color: appColors.surfaceContainer,
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(
                color: appColors.primaryGold.withValues(alpha: 0.25),
                width: 1,
              ),
            ),
            child: Icon(
              icon,
              color: appColors.primaryGold,
              size: 20.sp,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: appColors.textPrimary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: appColors.textSecondary,
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          trailing,
        ],
      ),
    );
  }

  Widget _buildDivider(AppThemeColors appColors) {
    return Divider(
      height: 1,
      thickness: 1,
      color: appColors.outline.withValues(alpha: 0.08),
    );
  }
}
