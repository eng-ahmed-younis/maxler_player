import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/rtl_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class OnboardingNextButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String? text;
  final AppThemeColors? appColors;

  const OnboardingNextButton({
    super.key,
    required this.onPressed,
    this.text,
    this.appColors,
  });

  @override
  Widget build(BuildContext context) {
    final colors = appColors ?? context.appColors;
    final isRtl = context.isRtl;
    final buttonText = text ?? context.currentLocalizations.next;

    return Container(
      width: double.infinity,
      height: 56.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18.r),
        boxShadow: [
          BoxShadow(
            color: colors.primaryGold.withValues(alpha: 0.28),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: colors.primaryGold,
        borderRadius: BorderRadius.circular(18.r),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(18.r),
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isRtl) ...[
                  Icon(
                    Icons.arrow_back_rounded,
                    color: Colors.black,
                    size: 24.sp,
                  ),
                  SizedBox(width: 10.w),
                ],
                Text(
                  buttonText,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (!isRtl) ...[
                  SizedBox(width: 10.w),
                  Icon(
                    Icons.arrow_back_rounded,
                    color: Colors.black,
                    size: 24.sp,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
