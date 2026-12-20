import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/domain/domain.dart';
import 'package:maxler_player/core/utils/extention/failure_message_mapper.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

enum ErrorDialogResult {
  retry,
  dismiss,
}

class AppErrorDialog extends StatelessWidget {
  final Failure failure;
  final VoidCallback? onRetry;

  const AppErrorDialog({
    super.key,
    required this.failure,
    this.onRetry,
  });

  static bool _isShowing = false;

  static Future<void> show(
    BuildContext context, {
    required Failure failure,
    VoidCallback? onRetry,
  }) async {
    if (_isShowing || !context.mounted) return;

    _isShowing = true;

    ErrorDialogResult? result;

    try {
      result = await showDialog<ErrorDialogResult>(
        context: context,
        useRootNavigator: true,
        builder: (_) => AppErrorDialog(
          failure: failure,
          onRetry: onRetry,
        ),
      );
    } finally {
      _isShowing = false;
    }

    if (result == ErrorDialogResult.retry && context.mounted) {
      onRetry?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.currentLocalizations;
    final errorMessage = failure.localizedMessage(l10n);

    return AlertDialog(
      backgroundColor: appColors.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24.r),
        side: BorderSide(
          color: appColors.outline.withValues(alpha: 0.2),
          width: 1.2,
        ),
      ),
      contentPadding: EdgeInsets.fromLTRB(24.w, 24.h, 24.w, 20.h),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Glowing Icon Badge
          Container(
            width: 58.r,
            height: 58.r,
            decoration: BoxDecoration(
              color: appColors.primaryGold.withValues(alpha: 0.15),
              shape: BoxShape.circle,
              border: Border.all(
                color: appColors.primaryGold.withValues(alpha: 0.3),
                width: 1.2,
              ),
            ),
            child: Icon(
              Icons.warning_amber_rounded,
              color: appColors.primaryGold,
              size: 30.sp,
            ),
          ),
          SizedBox(height: 16.h),

          // Title
          Text(
            l10n.soundSystemAlert,
            style: TextStyle(
              color: appColors.textPrimary,
              fontSize: 18.sp,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.3,
            ),
          ),
          SizedBox(height: 8.h),

          // Message
          Text(
            errorMessage,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: appColors.textSecondary,
              fontSize: 13.5.sp,
              height: 1.4,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 24.h),

          // Buttons Row
          Row(
            children: [
              if (onRetry != null) ...[
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.of(context).pop(
                        ErrorDialogResult.retry,
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: appColors.textPrimary,
                      side: BorderSide(
                        color: appColors.outline.withValues(alpha: 0.3),
                        width: 1,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14.r),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 13.h),
                    ),
                    child: Text(
                      l10n.retryAction,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 13.w),
              ],
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop(
                      ErrorDialogResult.dismiss,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appColors.primaryGold,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 13.h),
                    elevation: 0,
                  ),
                  child: Text(
                    l10n.dismissAction,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
