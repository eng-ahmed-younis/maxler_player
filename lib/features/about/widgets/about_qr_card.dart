import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/helpers/helpers.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/theme/maxler_typography.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class AboutQrCard extends StatelessWidget {
  final AppThemeColors appColors;
  final String appLink;
  final bool isLinkCopied;
  final VoidCallback onSharePressed;
  final VoidCallback onCopyPressed;

  const AboutQrCard({
    super.key,
    required this.appColors,
    required this.appLink,
    required this.isLinkCopied,
    required this.onSharePressed,
    required this.onCopyPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(
          color: appColors.outline.withValues(alpha: 0.12),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.qr_code_2_rounded,
                color: appColors.primaryGold,
                size: 20.sp,
              ),
              horizontalSpacing(8),
              Text(
                context.l10n.scanToDownload,
                style: MaxlerTypography.bodyMedium15(appColors.textPrimary).copyWith(
                  fontWeight: AppFontWeight.bold,
                ),
              ),
            ],
          ),

          verticalSpacing(18),

          // Styled QR Container with Gold Accent Framing
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.25),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: QrImageView(
              data: appLink,
              version: QrVersions.auto,
              size: 150.w,
              backgroundColor: Colors.white,
              eyeStyle: const QrEyeStyle(
                eyeShape: QrEyeShape.square,
                color: Color(0xFF141416),
              ),
              dataModuleStyle: const QrDataModuleStyle(
                dataModuleShape: QrDataModuleShape.square,
                color: Color(0xFF141416),
              ),
            ),
          ),

          verticalSpacing(18),

          // Clickable URL Preview Pill
          InkWell(
            onTap: onCopyPressed,
            borderRadius: BorderRadius.circular(12.r),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: appColors.surfaceContainer,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: isLinkCopied
                      ? appColors.success
                      : appColors.outline.withValues(alpha: 0.15),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    isLinkCopied ? Icons.check_circle_rounded : Icons.link_rounded,
                    color: isLinkCopied ? appColors.success : appColors.primaryGold,
                    size: 16.sp,
                  ),
                  horizontalSpacing(8),
                  Text(
                    isLinkCopied ? 'Link copied to clipboard!' : appLink,
                    style: MaxlerTypography.bodyRegular12(isLinkCopied ? appColors.success : appColors.textSecondary).copyWith(
                      fontWeight: AppFontWeight.medium,
                    ),
                  ),
                ],
              ),
            ),
          ),

          verticalSpacing(18),

          // Action Buttons Row
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: onSharePressed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appColors.primaryGold,
                    foregroundColor: Colors.black,
                    elevation: 0,
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                  ),
                  icon: Icon(Icons.share_rounded, size: 18.sp),
                  label: Text(
                    context.l10n.shareMaxlerPlayer,
                    style: MaxlerTypography.labelSemiBold13(Colors.black).copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              horizontalSpacing(10),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: onCopyPressed,
                  borderRadius: BorderRadius.circular(14.r),
                  child: Container(
                    padding: EdgeInsets.all(12.r),
                    decoration: BoxDecoration(
                      color: appColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(14.r),
                      border: Border.all(
                        color: isLinkCopied
                            ? appColors.success
                            : appColors.primaryGold.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Icon(
                      isLinkCopied ? Icons.check_rounded : Icons.copy_rounded,
                      color: isLinkCopied ? appColors.success : appColors.primaryGold,
                      size: 20.sp,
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
