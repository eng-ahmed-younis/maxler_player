import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/l10n/app_localizations.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class SelectPhotoBottomSheet extends StatelessWidget {
  final String? currentPhotoPath;

  static const String actionCamera = 'action_camera';
  static const String actionGallery = 'action_gallery';

  const SelectPhotoBottomSheet({
    super.key,
    this.currentPhotoPath,
  });

  static Future<String?> show({
    required BuildContext context,
    String? currentPhotoPath,
  }) {
    return showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      enableDrag: true,
      isDismissible: true,
      useSafeArea: true,
      builder: (context) => SelectPhotoBottomSheet(
        currentPhotoPath: currentPhotoPath,
      ),
    );
  }

  final List<Map<String, dynamic>> _presets = const [
    {
      'id': 'preset_headphones',
      'icon': Icons.headphones_rounded,
    },
    {
      'id': 'preset_vinyl',
      'icon': Icons.album_rounded,
    },
    {
      'id': 'preset_tube',
      'icon': Icons.radio_rounded,
    },
    {
      'id': 'preset_mic',
      'icon': Icons.mic_rounded,
    },
    {
      'id': 'preset_cassette',
      'icon': Icons.graphic_eq_rounded,
    },
    {
      'id': 'preset_wave',
      'icon': Icons.equalizer_rounded,
    },
  ];

  String _getPresetLabel(AppLocalizations l10n, String id) {
    return switch (id) {
      'preset_vinyl' => l10n.presetVinyl,
      'preset_tube' => l10n.presetTube,
      'preset_mic' => l10n.presetMic,
      'preset_cassette' => l10n.presetCassette,
      'preset_wave' => l10n.presetWave,
      _ => l10n.presetHeadphones,
    };
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.currentLocalizations;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        color: const Color(0xFF161512),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        border: Border.all(
          color: appColors.primaryGold.withValues(alpha: 0.25),
          width: 1,
        ),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 12.h),

            // Drag Handle
            Center(
              child: Container(
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: appColors.outline.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
            ),

            SizedBox(height: 16.h),

            // Sheet Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.selectProfilePhoto,
                  style: TextStyle(
                    color: appColors.textPrimary,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (currentPhotoPath != null && currentPhotoPath!.isNotEmpty)
                  TextButton.icon(
                    onPressed: () => Navigator.of(context).pop(''),
                    icon: Icon(Icons.delete_outline_rounded, size: 16.sp, color: appColors.error),
                    label: Text(
                      l10n.remove,
                      style: TextStyle(color: appColors.error, fontSize: 13.sp),
                    ),
                  ),
              ],
            ),

            SizedBox(height: 20.h),

            // Main Actions: Camera & Gallery Cards
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => Navigator.of(context).pop(actionCamera),
                    borderRadius: BorderRadius.circular(16.r),
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 12.w),
                      decoration: BoxDecoration(
                        color: appColors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(
                          color: appColors.primaryGold.withValues(alpha: 0.35),
                          width: 1.2,
                        ),
                      ),
                      child: Column(
                        children: [
                          Container(
                            padding: EdgeInsets.all(12.r),
                            decoration: BoxDecoration(
                              color: appColors.primaryGold.withValues(alpha: 0.15),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.camera_alt_rounded,
                              color: appColors.primaryGold,
                              size: 26.sp,
                            ),
                          ),
                          SizedBox(height: 10.h),
                          Text(
                            l10n.takePhoto,
                            style: TextStyle(
                              color: appColors.textPrimary,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            l10n.useCamera,
                            style: TextStyle(
                              color: appColors.textSecondary,
                              fontSize: 11.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 14.w),
                Expanded(
                  child: InkWell(
                    onTap: () => Navigator.of(context).pop(actionGallery),
                    borderRadius: BorderRadius.circular(16.r),
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 12.w),
                      decoration: BoxDecoration(
                        color: appColors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(
                          color: appColors.primaryGold.withValues(alpha: 0.35),
                          width: 1.2,
                        ),
                      ),
                      child: Column(
                        children: [
                          Container(
                            padding: EdgeInsets.all(12.r),
                            decoration: BoxDecoration(
                              color: appColors.primaryGold.withValues(alpha: 0.15),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.photo_library_rounded,
                              color: appColors.primaryGold,
                              size: 26.sp,
                            ),
                          ),
                          SizedBox(height: 10.h),
                          Text(
                            l10n.chooseGallery,
                            style: TextStyle(
                              color: appColors.textPrimary,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            l10n.selectFromDevice,
                            style: TextStyle(
                              color: appColors.textSecondary,
                              fontSize: 11.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 24.h),

            // Acoustic Presets Section
            Text(
              l10n.acousticPresets,
              style: TextStyle(
                color: appColors.textSecondary,
                fontSize: 11.sp,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2,
              ),
            ),

            SizedBox(height: 12.h),

            SizedBox(
              height: 84.h,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: _presets.length,
                separatorBuilder: (_, index) => SizedBox(width: 12.w),
                itemBuilder: (context, index) {
                  final preset = _presets[index];
                  final isSelected = currentPhotoPath == preset['id'];

                  return InkWell(
                    onTap: () => Navigator.of(context).pop(preset['id']),
                    borderRadius: BorderRadius.circular(16.r),
                    child: Container(
                      width: 72.w,
                      padding: EdgeInsets.all(8.r),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? appColors.primaryGold.withValues(alpha: 0.15)
                            : appColors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(
                          color: isSelected
                              ? appColors.primaryGold
                              : appColors.outline.withValues(alpha: 0.15),
                          width: isSelected ? 1.5 : 1,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            preset['icon'] as IconData,
                            color: appColors.primaryGold,
                            size: 26.sp,
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            _getPresetLabel(l10n, preset['id'] as String),
                            style: TextStyle(
                              color: appColors.textPrimary,
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w600,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }
}
