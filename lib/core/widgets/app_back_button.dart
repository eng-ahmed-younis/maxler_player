import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/utils/extention/rtl_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class AppBackButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Color? color;

  const AppBackButton({
    super.key,
    this.onPressed,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final isRtl = context.isRtl;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
      child: Material(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12.r),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed ?? () {
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            } else {
              try {
                if (context.canPop()) {
                  context.pop();
                }
              } catch (_) {}
            }
          },
          child: Container(
            width: 38.r,
            height: 38.r,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: appColors.outline.withValues(alpha: 0.15),
                width: 1,
              ),
            ),
            child: Center(
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: Icon(
                  isRtl ? Icons.arrow_forward_rounded : Icons.arrow_back_rounded,
                  color: color ?? appColors.textPrimary,
                  size: 20.sp,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
