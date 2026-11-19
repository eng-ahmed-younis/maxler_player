import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';

class MusicEmptyState extends StatelessWidget {
  final AppThemeColors appColors;

  const MusicEmptyState({
    super.key,
    required this.appColors,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
      child: Center(
        child: Text(
          context.currentLocalizations.selectTrackOrScan,
          style: TextStyle(
            color: appColors.textSecondary,
            fontSize: 14.sp,
          ),
        ),
      ),
    );
  }
}
