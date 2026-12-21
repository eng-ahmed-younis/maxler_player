import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:maxler_player/app/cubit/app_cubit.dart';
import 'package:maxler_player/app/cubit/app_state.dart';
import 'package:maxler_player/core/l10n/enum/app_language.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/rtl_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/features/player/widgets/now_playing_eq_sheet.dart';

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
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
        ),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.currentLocalizations;
    final isRtl = context.isRtl;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 8.h),
          Text(
            l10n.navSettings,
            style: TextStyle(
              color: appColors.textPrimary,
              fontSize: 28.sp,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.5,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            l10n.settingsSubtitle,
            style: TextStyle(
              color: appColors.textSecondary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 24.h),

          // Section 1: Audio Engine & DSP
          _buildSectionHeader(
            context,
            appColors,
            title: l10n.audioEngineAndDsp,
            icon: Icons.graphic_eq_rounded,
          ),
          SizedBox(height: 12.h),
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
                    isRtl
                        ? Icons.chevron_left_rounded
                        : Icons.chevron_right_rounded,
                    color: appColors.primaryGold,
                    size: 24.sp,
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
                      _showSnackBar(val
                          ? l10n.bitPerfectEnabledMsg
                          : l10n.bitPerfectDisabledMsg);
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
                      _showSnackBar(val
                          ? l10n.gaplessEnabledMsg
                          : l10n.gaplessDisabledMsg);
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
                      _showSnackBar(val
                          ? l10n.replayGainEnabledMsg
                          : l10n.replayGainDisabledMsg);
                    },
                    activeThumbColor: appColors.primaryGold,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 28.h),

          // Section 2: Storage & Media Vault
          _buildSectionHeader(
            context,
            appColors,
            title: l10n.storageAndMediaVault,
            icon: Icons.storage_rounded,
          ),
          SizedBox(height: 12.h),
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
                    isRtl
                        ? Icons.arrow_back_ios_rounded
                        : Icons.arrow_forward_ios_rounded,
                    color: appColors.primaryGold,
                    size: 18.sp,
                  ),
                  onTap: () {
                    if (serviceLocator.isRegistered<HomeBloc>()) {
                      serviceLocator<HomeBloc>()
                          .add(const ScanDeviceStorageEvent());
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
                    size: 24.sp,
                  ),
                  onTap: () async {
                    try {
                      final tempDir = await getTemporaryDirectory();
                      if (await tempDir.exists()) {
                        await tempDir.delete(recursive: true);
                        await tempDir.create();
                      }
                    } catch (_) {}
                    _showSnackBar(l10n.tempCacheClearedMsg);
                  },
                ),
              ],
            ),
          ),
          SizedBox(height: 28.h),

          // Section 3: Appearance & Localization
          _buildSectionHeader(
            context,
            appColors,
            title: l10n.appearanceAndLanguage,
            icon: Icons.language_rounded,
          ),
          SizedBox(height: 12.h),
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
                          size: 26.sp,
                        ),
                        items: [
                          DropdownMenuItem(
                            value: AppLanguage.english,
                            child: Text(
                              'English',
                              style: TextStyle(
                                color: appColors.textPrimary,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          DropdownMenuItem(
                            value: AppLanguage.arabic,
                            child: Text(
                              'العربية',
                              style: TextStyle(
                                color: appColors.textPrimary,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w700,
                              ),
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
                          size: 26.sp,
                        ),
                        items: [
                          DropdownMenuItem(
                            value: ThemeMode.system,
                            child: Text(
                              l10n.themeSystem,
                              style: TextStyle(
                                color: appColors.textPrimary,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          DropdownMenuItem(
                            value: ThemeMode.light,
                            child: Text(
                              l10n.themeLight,
                              style: TextStyle(
                                color: appColors.textPrimary,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          DropdownMenuItem(
                            value: ThemeMode.dark,
                            child: Text(
                              l10n.themeDark,
                              style: TextStyle(
                                color: appColors.textPrimary,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                        onChanged: (newMode) {
                          if (newMode != null) {
                            context.read<AppCubit>().setThemeMode(newMode);
                            _showSnackBar(
                                l10n.themeModeChangedMsg(newMode.name));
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
                          _showSnackBar(val
                              ? l10n.oledActiveMsg
                              : l10n.standardDarkActiveMsg);
                        },
                        activeThumbColor: appColors.primaryGold,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          SizedBox(height: 28.h),

          // Section 4: Privacy & System Guarantees
          _buildSectionHeader(
            context,
            appColors,
            title: l10n.privacyAndSystemGuarantees,
            icon: Icons.security_rounded,
          ),
          SizedBox(height: 12.h),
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
                    size: 24.sp,
                  ),
                ),
                _buildDivider(appColors),
                _buildTile(
                  appColors: appColors,
                  icon: Icons.info_outline_rounded,
                  title: l10n.aboutMaxlerPlayer,
                  subtitle: l10n.aboutMaxlerPlayerDesc,
                  trailing: Icon(
                    isRtl
                        ? Icons.chevron_left_rounded
                        : Icons.chevron_right_rounded,
                    color: appColors.primaryGold,
                    size: 24.sp,
                  ),
                  onTap: () {
                    context.push(AppRoutes.about);
                  },
                ),
              ],
            ),
          ),
          SizedBox(height: 40.h),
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
          size: 18.sp,
        ),
        SizedBox(width: 8.w),
        Text(
          title,
          style: TextStyle(
            color: appColors.primaryGold,
            fontSize: 15.sp,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.3,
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
        borderRadius: BorderRadius.circular(22.r),
        border: Border.all(
          color: appColors.primaryGold.withValues(alpha: 0.25),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: appColors.primaryGold.withValues(alpha: 0.05),
            blurRadius: 16,
            spreadRadius: 1,
          ),
        ],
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
        borderRadius: BorderRadius.circular(22.r),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 16.h),
          child: Row(
            children: [
              Container(
                width: 44.r,
                height: 44.r,
                decoration: BoxDecoration(
                  color: appColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(
                    color: appColors.primaryGold.withValues(alpha: 0.3),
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
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 3.h),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: appColors.textSecondary,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 10.w),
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
      color: appColors.outline.withValues(alpha: 0.12),
      indent: 18.w,
      endIndent: 18.w,
    );
  }
}
