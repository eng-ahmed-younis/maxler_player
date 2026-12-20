import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/domain/domain.dart';
import 'package:maxler_player/core/utils/extention/failure_message_mapper.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class AppErrorStateWidget extends StatelessWidget {
  final Failure? failure;
  final String? title;
  final String? message;
  final IconData? icon;
  final VoidCallback? onRetry;
  final bool isOffline;

  const AppErrorStateWidget({
    super.key,
    this.failure,
    this.title,
    this.message,
    this.icon,
    this.onRetry,
    this.isOffline = false,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.currentLocalizations;

    final resolvedMessage = message ?? (failure != null ? failure!.localizedMessage(l10n) : l10n.connectionError);
    final resolvedTitle = title ?? (isOffline ? l10n.offlineNoInternetTitle : l10n.soundSystemAlert);
    final resolvedIcon = icon ?? (isOffline ? Icons.wifi_off_rounded : Icons.warning_amber_rounded);

    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Glowing Icon Badge
            Container(
              width: 72.r,
              height: 72.r,
              decoration: BoxDecoration(
                color: appColors.primaryGold.withValues(alpha: 0.15),
                shape: BoxShape.circle,
                border: Border.all(
                  color: appColors.primaryGold.withValues(alpha: 0.3),
                  width: 1.4,
                ),
              ),
              child: Icon(
                resolvedIcon,
                color: appColors.primaryGold,
                size: 36.sp,
              ),
            ),
            SizedBox(height: 20.h),

            // Title
            Text(
              resolvedTitle,
              textAlign: TextAlign.center,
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
              resolvedMessage,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: appColors.textSecondary,
                fontSize: 14.sp,
                height: 1.4,
                fontWeight: FontWeight.w500,
              ),
            ),
            if (onRetry != null) ...[
              SizedBox(height: 24.h),
              SizedBox(
                width: 180.w,
                child: ElevatedButton.icon(
                  onPressed: onRetry,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appColors.primaryGold,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 13.h, horizontal: 16.w),
                    elevation: 0,
                  ),
                  icon: Icon(Icons.refresh_rounded, size: 18.sp),
                  label: Text(
                    l10n.retryAction,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
