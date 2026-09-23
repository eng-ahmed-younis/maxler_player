import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/helpers/helpers.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/theme/system/app_system_bar_style.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/rtl_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/profile/bloc/profile_bloc.dart';
import 'package:maxler_player/features/profile/bloc/profile_event.dart';
import 'package:maxler_player/features/profile/bloc/profile_state.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/features/profile/widgets/profile_header_card.dart';
import 'package:maxler_player/features/profile/widgets/select_photo_bottom_sheet.dart';
import 'package:go_router/go_router.dart';

import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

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

    final result = await SelectPhotoBottomSheet.show(
      context: context,
      currentPhotoPath: currentPhotoPath,
    );

    if (result == null || !context.mounted) return;

    if (result == SelectPhotoBottomSheet.actionCamera) {
      await _pickAndSaveImage(context, profileBloc, ImageSource.camera);
    } else if (result == SelectPhotoBottomSheet.actionGallery) {
      await _pickAndSaveImage(context, profileBloc, ImageSource.gallery);
    } else {
      profileBloc.add(ProfileEvent.updateUserPhoto(
        photoPath: result.isNotEmpty ? result : null,
      ));
    }
  }

  Future<void> _pickAndSaveImage(
    BuildContext context,
    ProfileBloc profileBloc,
    ImageSource source,
  ) async {
    try {
      final picker = ImagePicker();
      final xFile = await picker.pickImage(source: source);

      if (xFile != null && context.mounted) {
        final bytes = await xFile.readAsBytes();
        final appDir = await getApplicationDocumentsDirectory();
        final fileName = 'profile_${DateTime.now().millisecondsSinceEpoch}.jpg';
        final savedFile = File('${appDir.path}/$fileName');
        await savedFile.writeAsBytes(bytes);

        if (context.mounted) {
          profileBloc.add(ProfileEvent.updateUserPhoto(photoPath: savedFile.path));
        }
      }
    } catch (e) {
      debugPrint('Error picking image: $e');
      if (context.mounted) {
        final isChannelError = e.toString().contains('channel-error') ||
            e.toString().contains('Unable to establish connection');

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(isChannelError
                ? 'Please stop and rebuild the app (Full Restart) to register new native camera & gallery plugins.'
                : (source == ImageSource.camera
                    ? 'Camera access failed: $e'
                    : 'Gallery access failed: $e')),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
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
          final isRtl = context.isRtl;
          final percent = state.totalSpaceGb > 0 ? (state.usedSpaceGb / state.totalSpaceGb) * 100 : 0.0;
          final freeGb = state.totalSpaceGb - state.usedSpaceGb > 0 ? state.totalSpaceGb - state.usedSpaceGb : 0.0;

          return AnnotatedRegion<SystemUiOverlayStyle>(
            value: AppSystemBarStyle.styleFor(context),
            child: Scaffold(
            backgroundColor: appColors.surface,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              leading: IconButton(
                icon: Icon(
                  isRtl ? Icons.arrow_forward_rounded : Icons.arrow_back_rounded,
                  color: appColors.textPrimary,
                ),
                onPressed: () => context.pop(),
              ),
              title: Text(
                l10n.profileTitle,
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 20.sp,
                  fontWeight: AppFontWeight.bold,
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
                        verticalSpacing(24),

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
                                          fontWeight: AppFontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    l10n.indexed,
                                    style: TextStyle(
                                      color: appColors.primaryGold,
                                      fontSize: 10.sp,
                                      fontWeight: AppFontWeight.extraBold,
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
                                      fontWeight: AppFontWeight.extraBold,
                                    ),
                                  ),
                                  Text(
                                    l10n.percentFull(percent.toStringAsFixed(1)),
                                    style: TextStyle(
                                      color: appColors.primaryGold,
                                      fontSize: 12.sp,
                                      fontWeight: AppFontWeight.bold,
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
                                children: [
                                  Expanded(
                                    child: _buildStorageStatPill(
                                      appColors: appColors,
                                      dotColor: appColors.primaryGold,
                                      label: isRtl ? 'الموسيقى' : 'Music',
                                      gbText: '${state.musicGb.toStringAsFixed(1)} GB',
                                      countText: l10n.tracksCount(state.tracksCount.toString()),
                                    ),
                                  ),
                                  SizedBox(width: 8.w),
                                  Expanded(
                                    child: _buildStorageStatPill(
                                      appColors: appColors,
                                      dotColor: Colors.amber.shade700,
                                      label: isRtl ? 'الفيديو' : 'Video',
                                      gbText: '${state.videoGb.toStringAsFixed(1)} GB',
                                      countText: l10n.filesCount(state.videosCount.toString()),
                                    ),
                                  ),
                                  SizedBox(width: 8.w),
                                  Expanded(
                                    child: _buildStorageStatPill(
                                      appColors: appColors,
                                      dotColor: appColors.textSecondary.withValues(alpha: 0.4),
                                      label: isRtl ? 'المساحة الحرة' : 'Free Space',
                                      gbText: '${freeGb.toStringAsFixed(1)} GB',
                                      countText: isRtl ? 'متاحة' : 'Available',
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        verticalSpacing(16),

                        // Listening & Viewing History Card
                        InkWell(
                          onTap: () async {
                            await context.push(AppRoutes.history);
                            if (context.mounted) {
                              context.read<HomeBloc>().add(const HomeEvent.loadHomeMedia());
                            }
                          },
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
                                horizontalSpacing(14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        l10n.historyTitle,
                                        style: TextStyle(
                                          color: appColors.textPrimary,
                                          fontSize: 15.sp,
                                          fontWeight: AppFontWeight.bold,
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
                        verticalSpacing(16),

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
                                horizontalSpacing(14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        l10n.aboutMaxlerPlayer,
                                        style: TextStyle(
                                          color: appColors.textPrimary,
                                          fontSize: 15.sp,
                                          fontWeight: AppFontWeight.bold,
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
                        verticalSpacing(16),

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
                                      fontWeight: AppFontWeight.bold,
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
                                  Text(l10n.directPcmVal, style: TextStyle(color: appColors.textPrimary, fontSize: 13.sp, fontWeight: AppFontWeight.semiBold)),
                                ],
                              ),
                            ],
                          ),
                        ),
                        verticalSpacing(16),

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
                              horizontalSpacing(12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      l10n.vaultPrivacyGuarantee,
                                      style: TextStyle(
                                        color: appColors.textPrimary,
                                        fontSize: 14.sp,
                                        fontWeight: AppFontWeight.bold,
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
            ),
          );
        },
      ),
    );
  }

  Widget _buildStorageStatPill({
    required AppThemeColors appColors,
    required Color dotColor,
    required String label,
    required String gbText,
    required String countText,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: appColors.outline.withValues(alpha: 0.12),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 7.r,
                height: 7.r,
                decoration: BoxDecoration(
                  color: dotColor,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 6.w),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    color: appColors.textSecondary,
                    fontSize: 11.sp,
                    fontWeight: AppFontWeight.semiBold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: 4.h),
          Text(
            gbText,
            style: TextStyle(
              color: appColors.textPrimary,
              fontSize: 13.sp,
              fontWeight: AppFontWeight.extraBold,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 2.h),
          Text(
            countText,
            style: TextStyle(
              color: appColors.textSecondary,
              fontSize: 10.sp,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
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
    final l10n = context.l10n;

    return AlertDialog(
      backgroundColor: appColors.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
        side: BorderSide(
          color: appColors.primaryGold.withValues(alpha: 0.25),
        ),
      ),
      title: Text(
        l10n.editLocalAlias,
        style: TextStyle(
          color: appColors.textPrimary,
          fontSize: 18.sp,
          fontWeight: AppFontWeight.bold,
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
          hintText: l10n.editLocalAliasHint,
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
            l10n.cancel,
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
          child: Text(l10n.save),
        ),
      ],
    );
  }
}
