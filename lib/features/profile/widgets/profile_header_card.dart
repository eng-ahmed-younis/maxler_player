import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class ProfileHeaderCard extends StatelessWidget {
  final String userAlias;
  final String? userPhotoPath;
  final VoidCallback onEditAliasPressed;
  final VoidCallback onEditPhotoPressed;
  final VoidCallback onQrPressed;

  const ProfileHeaderCard({
    super.key,
    required this.userAlias,
    this.userPhotoPath,
    required this.onEditAliasPressed,
    required this.onEditPhotoPressed,
    required this.onQrPressed,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(height: 8.h),

        // Avatar Image & Camera Badge
        Stack(
          children: [
            InkWell(
              onTap: onEditPhotoPressed,
              borderRadius: BorderRadius.circular(50.r),
              child: Container(
                padding: EdgeInsets.all(3.r),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [appColors.primaryGold, appColors.primaryGold.withValues(alpha: 0.3)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: appColors.primaryGold.withValues(alpha: 0.25),
                      blurRadius: 16,
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: 46.r,
                  backgroundColor: appColors.surfaceContainerLow,
                  child: ClipOval(
                    child: SizedBox(
                      width: 92.r,
                      height: 92.r,
                      child: _buildAvatarContent(appColors),
                    ),
                  ),
                ),
              ),
            ),

            // Camera Edit Badge
            Positioned(
              right: 0,
              bottom: 0,
              child: GestureDetector(
                onTap: onEditPhotoPressed,
                child: Container(
                  padding: EdgeInsets.all(7.r),
                  decoration: BoxDecoration(
                    color: appColors.primaryGold,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: appColors.surface,
                      width: 2.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.3),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.camera_alt_rounded,
                    color: Colors.black,
                    size: 14.sp,
                  ),
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 14.h),

        Text(
          userAlias,
          style: TextStyle(
            color: appColors.textPrimary,
            fontSize: 22.sp,
            fontWeight: AppFontWeight.extraBold,
            letterSpacing: -0.3,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          l10n.profileUserSubtitle,
          style: TextStyle(
            color: appColors.primaryGold,
            fontSize: 12.sp,
            fontWeight: AppFontWeight.semiBold,
          ),
        ),
        SizedBox(height: 16.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: ElevatedButton.icon(
                onPressed: onEditAliasPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: appColors.surfaceContainerLow,
                  foregroundColor: appColors.primaryGold,
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    side: BorderSide(color: appColors.primaryGold.withValues(alpha: 0.3)),
                  ),
                  elevation: 0,
                ),
                icon: Icon(Icons.edit_note_rounded, size: 18.sp),
                label: Text(
                  l10n.editLocalAlias,
                  style: TextStyle(fontSize: 13.sp, fontWeight: AppFontWeight.semiBold),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            SizedBox(width: 12.w),
            IconButton(
              onPressed: onQrPressed,
              style: IconButton.styleFrom(
                backgroundColor: appColors.surfaceContainerLow,
                padding: EdgeInsets.all(12.r),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  side: BorderSide(color: appColors.outline.withValues(alpha: 0.15)),
                ),
              ),
              icon: Icon(Icons.qr_code_rounded, color: appColors.textSecondary, size: 20.sp),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAvatarContent(dynamic appColors) {
    if (userPhotoPath != null && userPhotoPath!.isNotEmpty) {
      if (userPhotoPath!.startsWith('preset_')) {
        IconData iconData;
        switch (userPhotoPath) {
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
        return Icon(iconData, size: 44.sp, color: appColors.primaryGold);
      }

      final file = File(userPhotoPath!);
      if (file.existsSync()) {
        return Image.file(
          file,
          key: ValueKey(userPhotoPath),
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
        );
      }
    }

    return Icon(
      Icons.headphones_rounded,
      size: 44.sp,
      color: appColors.primaryGold,
    );
  }
}
