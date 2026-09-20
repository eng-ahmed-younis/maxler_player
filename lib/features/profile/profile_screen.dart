import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/profile/bloc/profile_bloc.dart';
import 'package:maxler_player/features/profile/bloc/profile_event.dart';
import 'package:maxler_player/features/profile/bloc/profile_state.dart';
import 'package:maxler_player/features/profile/widgets/profile_header_card.dart';
import 'package:maxler_player/features/profile/widgets/select_photo_bottom_sheet.dart';
import 'package:go_router/go_router.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _showEditAliasDialog(BuildContext context, String currentAlias) async {
    final profileBloc = context.read<ProfileBloc>();

    final newAlias = await showDialog<String>(
      context: context,
      builder: (dialogContext) => _EditAliasDialog(currentAlias: currentAlias),
    );

    if (newAlias != null && newAlias.isNotEmpty && context.mounted) {
      profileBloc.add(ProfileEvent.updateLocalAlias(alias: newAlias));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Updated user alias to "$newAlias"'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _showSelectPhotoBottomSheet(BuildContext context, String? currentPhotoPath) async {
    final profileBloc = context.read<ProfileBloc>();

    final selectedPhoto = await SelectPhotoBottomSheet.show(
      context: context,
      currentPhotoPath: currentPhotoPath,
    );

    if (selectedPhoto != null && context.mounted) {
      profileBloc.add(ProfileEvent.updateUserPhoto(
        photoPath: selectedPhoto.isNotEmpty ? selectedPhoto : null,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: serviceLocator<ProfileBloc>()..add(const ProfileEvent.loadProfile()),
      child: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state.rescanSummary != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.rescanSummary!),
                backgroundColor: context.appColors.surfaceContainerLow,
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
        builder: (context, state) {
          final appColors = context.appColors;
          final l10n = context.l10n;
          final percent = state.totalSpaceGb > 0 ? (state.usedSpaceGb / state.totalSpaceGb) * 100 : 0.0;
          final freeGb = state.totalSpaceGb - state.usedSpaceGb > 0 ? state.totalSpaceGb - state.usedSpaceGb : 0.0;

          return Scaffold(
            backgroundColor: appColors.surface,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              leading: IconButton(
                icon: Icon(Icons.arrow_back_rounded, color: appColors.textPrimary),
                onPressed: () => context.pop(),
              ),
              title: Text(
                l10n.profileTitle,
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            body: state.isLoading
                ? Center(
                    child: CircularProgressIndicator(color: appColors.primaryGold),
                  )
                : SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // User Avatar & Header Card
                        ProfileHeaderCard(
                          userAlias: state.userAlias,
                          userPhotoPath: state.userPhotoPath,
                          onEditAliasPressed: () => _showEditAliasDialog(context, state.userAlias),
                          onEditPhotoPressed: () => _showSelectPhotoBottomSheet(context, state.userPhotoPath),
                          onQrPressed: () => context.push(AppRoutes.about),
                        ),
                        SizedBox(height: 24.h),

                        // Storage Vault Card
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(16.r),
                          decoration: BoxDecoration(
                            color: appColors.surfaceContainerLow.withValues(alpha: 0.35),
                            borderRadius: BorderRadius.circular(16.r),
                            border: Border.all(color: appColors.outline.withValues(alpha: 0.12)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Icon(Icons.sd_storage_rounded, color: appColors.primaryGold, size: 20.sp),
                                      SizedBox(width: 8.w),
                                      Text(
                                        l10n.localVaultStorage,
                                        style: TextStyle(
                                          color: appColors.textPrimary,
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    l10n.indexed,
                                    style: TextStyle(
                                      color: appColors.primaryGold,
                                      fontSize: 10.sp,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 14.h),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${state.usedSpaceGb.toStringAsFixed(1)} GB / ${state.totalSpaceGb.toStringAsFixed(0)} GB',
                                    style: TextStyle(
                                      color: appColors.textPrimary,
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  Text(
                                    l10n.percentFull(percent.toStringAsFixed(1)),
                                    style: TextStyle(
                                      color: appColors.primaryGold,
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 8.h),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(4.r),
                                child: LinearProgressIndicator(
                                  value: state.totalSpaceGb > 0 ? (state.usedSpaceGb / state.totalSpaceGb).clamp(0.0, 1.0) : 0.0,
                                  minHeight: 6.h,
                                  backgroundColor: appColors.surfaceContainerLow,
                                  color: appColors.primaryGold,
                                ),
                              ),
                              SizedBox(height: 12.h),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('Music: ${state.musicGb.toStringAsFixed(1)} GB (${state.tracksCount} tracks)', style: TextStyle(color: appColors.textSecondary, fontSize: 11.sp)),
                                  Text('Video: ${state.videoGb.toStringAsFixed(1)} GB (${state.videosCount} videos)', style: TextStyle(color: appColors.textSecondary, fontSize: 11.sp)),
                                  Text('Free: ${freeGb.toStringAsFixed(1)} GB', style: TextStyle(color: appColors.textSecondary, fontSize: 11.sp)),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 16.h),

                        // Listening & Viewing History Card
                        InkWell(
                          onTap: () => context.push(AppRoutes.history),
                          borderRadius: BorderRadius.circular(16.r),
                          child: Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(16.r),
                            decoration: BoxDecoration(
                              color: appColors.surfaceContainerLow.withValues(alpha: 0.35),
                              borderRadius: BorderRadius.circular(16.r),
                              border: Border.all(color: appColors.outline.withValues(alpha: 0.12)),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.all(10.r),
                                  decoration: BoxDecoration(
                                    color: appColors.primaryGold.withValues(alpha: 0.15),
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                  child: Icon(Icons.history_rounded, color: appColors.primaryGold, size: 22.sp),
                                ),
                                SizedBox(width: 14.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        l10n.historyTitle,
                                        style: TextStyle(
                                          color: appColors.textPrimary,
                                          fontSize: 15.sp,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      SizedBox(height: 2.h),
                                      Text(
                                        l10n.historySubtitle,
                                        style: TextStyle(
                                          color: appColors.textSecondary,
                                          fontSize: 12.sp,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  Directionality.of(context) == TextDirection.rtl
                                      ? Icons.chevron_left_rounded
                                      : Icons.chevron_right_rounded,
                                  color: appColors.textSecondary,
                                  size: 22.sp,
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 16.h),

                        // About App Card
                        InkWell(
                          onTap: () => context.push(AppRoutes.about),
                          borderRadius: BorderRadius.circular(16.r),
                          child: Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(16.r),
                            decoration: BoxDecoration(
                              color: appColors.surfaceContainerLow.withValues(alpha: 0.35),
                              borderRadius: BorderRadius.circular(16.r),
                              border: Border.all(color: appColors.outline.withValues(alpha: 0.12)),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.all(10.r),
                                  decoration: BoxDecoration(
                                    color: appColors.primaryGold.withValues(alpha: 0.15),
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                  child: Icon(Icons.info_outline_rounded, color: appColors.primaryGold, size: 22.sp),
                                ),
                                SizedBox(width: 14.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        l10n.aboutMaxlerPlayer,
                                        style: TextStyle(
                                          color: appColors.textPrimary,
                                          fontSize: 15.sp,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      SizedBox(height: 2.h),
                                      Text(
                                        l10n.aboutMaxlerPlayerDesc,
                                        style: TextStyle(
                                          color: appColors.textSecondary,
                                          fontSize: 12.sp,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  Directionality.of(context) == TextDirection.rtl
                                      ? Icons.chevron_left_rounded
                                      : Icons.chevron_right_rounded,
                                  color: appColors.textSecondary,
                                  size: 22.sp,
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 16.h),

                        // Audio & Hardware Card
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(16.r),
                          decoration: BoxDecoration(
                            color: appColors.surfaceContainerLow.withValues(alpha: 0.35),
                            borderRadius: BorderRadius.circular(16.r),
                            border: Border.all(color: appColors.outline.withValues(alpha: 0.12)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.hardware_rounded, color: appColors.primaryGold, size: 20.sp),
                                  SizedBox(width: 8.w),
                                  Text(
                                    l10n.hardwareAndSignalChain,
                                    style: TextStyle(
                                      color: appColors.textPrimary,
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 12.h),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(l10n.bitPerfectOutput, style: TextStyle(color: appColors.textSecondary, fontSize: 13.sp)),
                                  Switch(
                                    value: state.bitPerfectEnabled,
                                    onChanged: (val) {
                                      context.read<ProfileBloc>().add(ProfileEvent.toggleBitPerfect(enabled: val));
                                    },
                                    activeThumbColor: appColors.primaryGold,
                                  ),
                                ],
                              ),
                              SizedBox(height: 8.h),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(l10n.outputPipeline, style: TextStyle(color: appColors.textSecondary, fontSize: 13.sp)),
                                  Text(l10n.directPcmVal, style: TextStyle(color: appColors.textPrimary, fontSize: 13.sp, fontWeight: FontWeight.w600)),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 16.h),

                        // Privacy Guarantee Card
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(16.r),
                          decoration: BoxDecoration(
                            color: appColors.surfaceContainerLow.withValues(alpha: 0.6),
                            borderRadius: BorderRadius.circular(16.r),
                            border: Border.all(color: appColors.primaryGold.withValues(alpha: 0.2)),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.security_rounded, color: appColors.primaryGold, size: 24.sp),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      l10n.vaultPrivacyGuarantee,
                                      style: TextStyle(
                                        color: appColors.textPrimary,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      l10n.vaultPrivacyDesc,
                                      style: TextStyle(
                                        color: appColors.textSecondary,
                                        fontSize: 11.sp,
                                        height: 1.3,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 32.h),
                      ],
                    ),
                  ),
          );
        },
      ),
    );
  }
}

class _EditAliasDialog extends StatefulWidget {
  final String currentAlias;

  const _EditAliasDialog({required this.currentAlias});

  @override
  State<_EditAliasDialog> createState() => _EditAliasDialogState();
}

class _EditAliasDialogState extends State<_EditAliasDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.currentAlias);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return AlertDialog(
      backgroundColor: appColors.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
        side: BorderSide(
          color: appColors.primaryGold.withValues(alpha: 0.25),
        ),
      ),
      title: Text(
        'Edit Local Alias',
        style: TextStyle(
          color: appColors.textPrimary,
          fontSize: 18.sp,
          fontWeight: FontWeight.w700,
        ),
      ),
      content: TextField(
        controller: _controller,
        autofocus: true,
        textInputAction: TextInputAction.done,
        onSubmitted: (val) {
          final text = val.trim();
          if (text.isNotEmpty) {
            Navigator.of(context).pop(text);
          } else {
            Navigator.of(context).pop();
          }
        },
        cursorColor: appColors.primaryGold,
        style: TextStyle(color: appColors.textPrimary, fontSize: 15.sp),
        decoration: InputDecoration(
          hintText: 'Enter local alias...',
          hintStyle: TextStyle(color: appColors.textSecondary),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: appColors.outline.withValues(alpha: 0.3)),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: appColors.primaryGold),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(
            'Cancel',
            style: TextStyle(color: appColors.textSecondary),
          ),
        ),
        ElevatedButton(
          onPressed: () {
            final text = _controller.text.trim();
            if (text.isNotEmpty) {
              Navigator.of(context).pop(text);
            } else {
              Navigator.of(context).pop();
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: appColors.primaryGold,
            foregroundColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.r),
            ),
          ),
          child: const Text('Save'),
        ),
      ],
    );
  }
}
