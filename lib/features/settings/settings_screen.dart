import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:maxler_player/app/cubit/app_cubit.dart';
import 'package:maxler_player/app/cubit/app_state.dart';
import 'package:maxler_player/core/helpers/helpers.dart';
import 'package:maxler_player/core/l10n/enum/app_language.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/rtl_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/features/player/widgets/now_playing_eq_sheet.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';
import 'package:maxler_player/core/theme/maxler_typography.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _bitPerfectEnabled = true;
  bool _gaplessPlayback = true;
  bool _replayGain = false;

  void _showSnackBar(String message) {
    UiHelper.showSnackBar(
      context,
      message: message,
      duration: const Duration(seconds: 2),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.l10n;
    final isRtl = context.isRtl;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 8.h),
          Text(
            l10n.navSettings,
            style: TextStyle(
              color: appColors.textPrimary,
              fontSize: 24.sp,
              fontWeight: AppFontWeight.extraBold,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            l10n.settingsSubtitle,
            style: TextStyle(
              color: appColors.textSecondary,
              fontSize: 12.sp,
            ),
          ),
          SizedBox(height: 20.h),

          // Section 1: Audio Engine & DSP
          _buildSectionHeader(
            context,
            appColors,
            title: l10n.audioEngineAndDsp,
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
                  title: l10n.precisionGraphicEq,
                  subtitle: l10n.precisionGraphicEqDesc,
                  trailing: Icon(
                    isRtl ? Icons.chevron_left_rounded : Icons.chevron_right_rounded,
                    color: appColors.textSecondary,
                    size: 20.sp,
                  ),
                  onTap: () {
                    NowPlayingEqSheet.show(context);
                  },
                ),
                _buildDivider(appColors),
                _buildTile(
                  appColors: appColors,
                  icon: Icons.electric_bolt_rounded,
                  title: l10n.bitPerfectOutput,
                  subtitle: l10n.bitPerfectOutputDesc,
                  trailing: Switch(
                    value: _bitPerfectEnabled,
                    onChanged: (val) {
                      setState(() {
                        _bitPerfectEnabled = val;
                      });
                      _showSnackBar(val ? l10n.bitPerfectEnabledMsg : l10n.bitPerfectDisabledMsg);
                    },
                    activeThumbColor: appColors.primaryGold,
                  ),
                ),
                _buildDivider(appColors),
                _buildTile(
                  appColors: appColors,
                  icon: Icons.all_inclusive_rounded,
                  title: l10n.gaplessPlayback,
                  subtitle: l10n.gaplessPlaybackDesc,
                  trailing: Switch(
                    value: _gaplessPlayback,
                    onChanged: (val) {
                      setState(() {
                        _gaplessPlayback = val;
                      });
                      _showSnackBar(val ? l10n.gaplessEnabledMsg : l10n.gaplessDisabledMsg);
                    },
                    activeThumbColor: appColors.primaryGold,
                  ),
                ),
                _buildDivider(appColors),
                _buildTile(
                  appColors: appColors,
                  icon: Icons.volume_up_rounded,
                  title: l10n.replayGain,
                  subtitle: l10n.replayGainDesc,
                  trailing: Switch(
                    value: _replayGain,
                    onChanged: (val) {
                      setState(() {
                        _replayGain = val;
                      });
                      _showSnackBar(val ? l10n.replayGainEnabledMsg : l10n.replayGainDisabledMsg);
                    },
                    activeThumbColor: appColors.primaryGold,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 24.h),

          // Section 2: Storage & Media Vault
          _buildSectionHeader(
            context,
            appColors,
            title: l10n.storageAndMediaVault,
            icon: Icons.storage_rounded,
          ),
          SizedBox(height: 10.h),
          _buildSettingsCard(
            appColors: appColors,
            child: Column(
              children: [
                _buildTile(
                  appColors: appColors,
                  icon: Icons.refresh_rounded,
                  title: l10n.rescanStorage,
                  subtitle: l10n.permissionFeature2Subtitle,
                  trailing: Icon(
                    isRtl ? Icons.arrow_back_ios_rounded : Icons.arrow_forward_ios_rounded,
                    color: appColors.textSecondary,
                    size: 16.sp,
                  ),
                  onTap: () {
                    if (serviceLocator.isRegistered<HomeBloc>()) {
                      serviceLocator<HomeBloc>().add(const ScanDeviceStorageEvent());
                    }
                    _showSnackBar(l10n.scanningDeviceStorageMsg);
                  },
                ),
                _buildDivider(appColors),
                _buildTile(
                  appColors: appColors,
                  icon: Icons.cleaning_services_rounded,
                  title: l10n.clearTempAudioCache,
                  subtitle: l10n.clearTempAudioCacheDesc,
                  trailing: Icon(
                    Icons.delete_sweep_rounded,
                    color: appColors.primaryGold,
                    size: 20.sp,
                  ),
                  onTap: () {
                    _showSnackBar(l10n.tempCacheClearedMsg);
                  },
                ),
              ],
            ),
          ),
          SizedBox(height: 24.h),

          // Section 3: Appearance & Localization
          _buildSectionHeader(
            context,
            appColors,
            title: l10n.appearanceAndLanguage,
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
                      title: l10n.appLanguage,
                      subtitle: state.language == AppLanguage.english
                          ? 'English'
                          : 'العربية',
                      trailing: DropdownButton<AppLanguage>(
                        value: state.language,
                        underline: const SizedBox.shrink(),
                        dropdownColor: appColors.surfaceContainerLow,
                        icon: Icon(
                          Icons.arrow_drop_down_rounded,
                          color: appColors.primaryGold,
                        ),
                        items: [
                          DropdownMenuItem(
                            value: AppLanguage.english,
                            child: Text(
                              'English',
                              style: TextStyle(color: appColors.textPrimary),
                            ),
                          ),
                          DropdownMenuItem(
                            value: AppLanguage.arabic,
                            child: Text(
                              'العربية',
                              style: TextStyle(color: appColors.textPrimary),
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
                    _buildDivider(appColors),
                    _buildTile(
                      appColors: appColors,
                      icon: Icons.brightness_6_rounded,
                      title: l10n.themeModeLabel,
                      subtitle: state.themeMode == ThemeMode.system
                          ? l10n.themeSystem
                          : state.themeMode == ThemeMode.light
                              ? l10n.themeLight
                              : l10n.themeDark,
                      trailing: DropdownButton<ThemeMode>(
                        value: state.themeMode,
                        underline: const SizedBox.shrink(),
                        dropdownColor: appColors.surfaceContainerLow,
                        icon: Icon(
                          Icons.arrow_drop_down_rounded,
                          color: appColors.primaryGold,
                        ),
                        items: [
                          DropdownMenuItem(
                            value: ThemeMode.system,
                            child: Text(
                              l10n.themeSystem,
                              style: TextStyle(color: appColors.textPrimary),
                            ),
                          ),
                          DropdownMenuItem(
                            value: ThemeMode.light,
                            child: Text(
                              l10n.themeLight,
                              style: TextStyle(color: appColors.textPrimary),
                            ),
                          ),
                          DropdownMenuItem(
                            value: ThemeMode.dark,
                            child: Text(
                              l10n.themeDark,
                              style: TextStyle(color: appColors.textPrimary),
                            ),
                          ),
                        ],
                        onChanged: (newMode) {
                          if (newMode != null) {
                            context.read<AppCubit>().setThemeMode(newMode);
                            _showSnackBar(l10n.themeModeChangedMsg(newMode.name));
                          }
                        },
                      ),
                    ),
                    _buildDivider(appColors),
                    _buildTile(
                      appColors: appColors,
                      icon: Icons.dark_mode_rounded,
                      title: l10n.oledPureBlackTheme,
                      subtitle: l10n.oledPureBlackThemeDesc,
                      trailing: Switch(
                        value: state.oledBlackMode,
                        onChanged: (val) {
                          context.read<AppCubit>().setOledBlack(val);
                          _showSnackBar(val ? l10n.oledActiveMsg : l10n.standardDarkActiveMsg);
                        },
                        activeThumbColor: appColors.primaryGold,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          SizedBox(height: 24.h),

          // Section 4: Privacy & System Guarantees
          _buildSectionHeader(
            context,
            appColors,
            title: l10n.privacyAndSystemGuarantees,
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
                  title: l10n.offlineSanctuaryGuarantee,
                  subtitle: l10n.offlineSanctuaryGuaranteeDesc,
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
                  title: l10n.aboutMaxlerPlayer,
                  subtitle: l10n.aboutMaxlerPlayerDesc,
                  trailing: Icon(
                    isRtl ? Icons.chevron_left_rounded : Icons.chevron_right_rounded,
                    color: appColors.textSecondary,
                    size: 20.sp,
                  ),
                  onTap: () {
                    context.push(AppRoutes.about);
                  },
                ),
              ],
            ),
          ),
          verticalSpacing(24),

          // FutureBuilder is used here because `PackageInfo.fromPlatform()` is an async Future call
          // that queries the native Android/iOS platform channel for version & build metadata.
          FutureBuilder<PackageInfo>(
            future: PackageInfo.fromPlatform(),
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                final info = snapshot.data!;
                return Center(
                  child: Text(
                    '${info.appName} v${info.version} (Build ${info.buildNumber})',
                    style: MaxlerTypography.labelMedium11(
                      appColors.textSecondary.withValues(alpha: 0.6),
                    ),
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
          verticalSpacing(36),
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
            fontSize: 13.sp,
            fontWeight: AppFontWeight.bold,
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
        borderRadius: BorderRadius.circular(18.r),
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
    VoidCallback? onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18.r),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
          child: Row(
            children: [
              Container(
                width: 38.r,
                height: 38.r,
                decoration: BoxDecoration(
                  color: appColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(12.r),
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
              SizedBox(width: 14.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: appColors.textPrimary,
                        fontSize: 14.sp,
                        fontWeight: AppFontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: appColors.textSecondary,
                        fontSize: 11.5.sp,
                        fontWeight: AppFontWeight.regular,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              trailing,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDivider(AppThemeColors appColors) {
    return Divider(
      height: 1,
      thickness: 1,
      color: appColors.outline.withValues(alpha: 0.08),
      indent: 16.w,
      endIndent: 16.w,
    );
  }
}
