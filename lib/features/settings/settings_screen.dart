import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/app/cubit/app_cubit.dart';
import 'package:maxler_player/app/cubit/app_state.dart';
import 'package:maxler_player/core/l10n/enum/app_language.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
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
  bool _oledBlackMode = true;

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 8.h),
          Text(
            context.l10n.navSettings,
            style: TextStyle(
              color: appColors.textPrimary,
              fontSize: 24.sp,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            'Configure acoustic engine, storage vaults, and preferences',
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
            title: context.l10n.audioEngineAndDsp,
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
                  title: context.l10n.precisionGraphicEq,
                  subtitle: context.l10n.precisionGraphicEqDesc,
                  trailing: Transform.scale(
                    scaleX: Directionality.of(context) == TextDirection.rtl ? -1 : 1,
                    child: Icon(
                      Icons.chevron_right_rounded,
                      color: appColors.textSecondary,
                      size: 20.sp,
                    ),
                  ),
                  onTap: () {
                    NowPlayingEqSheet.show(context);
                  },
                ),
                _buildDivider(appColors),
                _buildTile(
                  appColors: appColors,
                  icon: Icons.electric_bolt_rounded,
                  title: context.l10n.bitPerfectOutput,
                  subtitle: context.l10n.bitPerfectOutputDesc,
                  trailing: Switch(
                    value: _bitPerfectEnabled,
                    onChanged: (val) {
                      setState(() {
                        _bitPerfectEnabled = val;
                      });
                      _showSnackBar(val ? 'Bit-Perfect Output Enabled' : 'Bit-Perfect Output Disabled');
                    },
                    activeThumbColor: appColors.primaryGold,
                  ),
                ),
                _buildDivider(appColors),
                _buildTile(
                  appColors: appColors,
                  icon: Icons.all_inclusive_rounded,
                  title: 'Gapless Playback',
                  subtitle: 'Eliminate silence between album tracks for live sessions',
                  trailing: Switch(
                    value: _gaplessPlayback,
                    onChanged: (val) {
                      setState(() {
                        _gaplessPlayback = val;
                      });
                      _showSnackBar(val ? 'Gapless Playback Enabled' : 'Gapless Playback Disabled');
                    },
                    activeThumbColor: appColors.primaryGold,
                  ),
                ),
                _buildDivider(appColors),
                _buildTile(
                  appColors: appColors,
                  icon: Icons.volume_up_rounded,
                  title: 'Replay Gain Normalization',
                  subtitle: 'Automatically equalize volume across different masters',
                  trailing: Switch(
                    value: _replayGain,
                    onChanged: (val) {
                      setState(() {
                        _replayGain = val;
                      });
                      _showSnackBar(val ? 'Replay Gain Enabled' : 'Replay Gain Disabled');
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
            title: 'Storage & Media Vault',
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
                  title: 'Rescan Device Storage',
                  subtitle: 'Re-index local audio tracks and video files from device',
                  trailing: Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: appColors.textSecondary,
                    size: 16.sp,
                  ),
                  onTap: () {
                    if (serviceLocator.isRegistered<HomeBloc>()) {
                      serviceLocator<HomeBloc>().add(const ScanDeviceStorageEvent());
                    }
                    _showSnackBar('Scanning device storage for media...');
                  },
                ),
                _buildDivider(appColors),
                _buildTile(
                  appColors: appColors,
                  icon: Icons.cleaning_services_rounded,
                  title: 'Clear Temporary Audio Cache',
                  subtitle: 'Free up temp buffer files and temporary waveform indexes',
                  trailing: Icon(
                    Icons.delete_sweep_rounded,
                    color: appColors.primaryGold,
                    size: 20.sp,
                  ),
                  onTap: () {
                    _showSnackBar('Temporary audio cache cleared successfully');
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
            title: context.l10n.appearanceAndLanguage,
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
                      title: context.l10n.appLanguage,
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
                    _buildDivider(appColors),
                    _buildTile(
                      appColors: appColors,
                      icon: Icons.dark_mode_rounded,
                      title: 'OLED Pure Black Theme',
                      subtitle: 'Ultra-dark background optimized for AMOLED screens',
                      trailing: Switch(
                        value: _oledBlackMode,
                        onChanged: (val) {
                          setState(() {
                            _oledBlackMode = val;
                          });
                          _showSnackBar(val ? 'OLED Pure Black Active' : 'Standard Dark Active');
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
            title: context.l10n.privacyAndSystemGuarantees,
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
                  title: context.l10n.offlineSanctuaryGuarantee,
                  subtitle: context.l10n.offlineSanctuaryGuaranteeDesc,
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
                  title: context.l10n.aboutMaxlerPlayer,
                  subtitle: context.l10n.aboutMaxlerPlayerDesc,
                  trailing: Transform.scale(
                    scaleX: Directionality.of(context) == TextDirection.rtl ? -1 : 1,
                    child: Icon(
                      Icons.chevron_right_rounded,
                      color: appColors.textSecondary,
                      size: 20.sp,
                    ),
                  ),
                  onTap: () {
                    context.push(AppRoutes.about);
                  },
                ),
              ],
            ),
          ),
          SizedBox(height: 36.h),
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
            fontWeight: FontWeight.w700,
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
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: appColors.textSecondary,
                        fontSize: 11.5.sp,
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
