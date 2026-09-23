import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';
import 'package:maxler_player/core/theme/maxler_typography.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

abstract class UiHelper {
  /// Displays a floating custom SnackBar with consistent styling and optional icons.
  static void showSnackBar(
    BuildContext context, {
    required String message,
    IconData icon = Icons.info_outline_rounded,
    Duration duration = const Duration(seconds: 3),
    bool isError = false,
  }) {
    final appColors = context.appColors;
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: appColors.surfaceContainerLow,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14.r),
          side: BorderSide(
            color: isError
                ? Colors.red.withValues(alpha: 0.5)
                : appColors.primaryGold.withValues(alpha: 0.4),
            width: 1,
          ),
        ),
        duration: duration,
        content: Row(
          children: [
            Icon(
              icon,
              color: isError ? Colors.redAccent : appColors.primaryGold,
              size: 20.sp,
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Text(
                message,
                style: MaxlerTypography.labelSemiBold13(appColors.textPrimary),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Displays a confirmation modal dialog with confirm and cancel actions.
  static Future<bool> showConfirmationDialog(
    BuildContext context, {
    required String title,
    required String content,
    String confirmText = 'Confirm',
    String cancelText = 'Cancel',
    bool isDestructive = false,
  }) async {
    final appColors = context.appColors;
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: appColors.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
          side: BorderSide(
            color: appColors.primaryGold.withValues(alpha: 0.2),
          ),
        ),
        title: Text(
          title,
          style: MaxlerTypography.titleSemiBold16(appColors.textPrimary).copyWith(
            fontWeight: AppFontWeight.bold,
          ),
        ),
        content: Text(
          content,
          style: MaxlerTypography.labelSemiBold13(appColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(
              cancelText,
              style: MaxlerTypography.labelSemiBold13(appColors.textSecondary),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor:
                  isDestructive ? Colors.redAccent : appColors.primaryGold,
              foregroundColor: isDestructive
                  ? Colors.white
                  : appColors.surfaceContainerLow,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(
              confirmText,
              style: MaxlerTypography.labelSemiBold13(
                isDestructive ? Colors.white : appColors.surfaceContainerLow,
              ).copyWith(
                fontWeight: AppFontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
    return result ?? false;
  }
}
