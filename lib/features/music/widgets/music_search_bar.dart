import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class MusicSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const MusicSearchBar({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Container(
        height: 50.h,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        decoration: BoxDecoration(
          color: appColors.surfaceContainerLow,
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: appColors.outline.withValues(alpha: 0.12),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.search_rounded,
              color: appColors.textSecondary.withValues(alpha: 0.7),
              size: 24.sp,
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: TextField(
                controller: controller,
                onChanged: onChanged,
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
                decoration: InputDecoration(
                  // Remove default border across all states
                  border: InputBorder.none,
                  // Remove enabled border
                  enabledBorder: InputBorder.none,
                  // Remove focused border
                  focusedBorder: InputBorder.none,
                  // Remove disabled border
                  disabledBorder: InputBorder.none,
                  // Remove error border
                  errorBorder: InputBorder.none,
                  // Remove focused error border
                  focusedErrorBorder: InputBorder.none,

                  // Disable internal background filling
                  filled: false,

                  // Smooth search hint text
                  hintText: context.currentLocalizations.searchTracksHint,
                  hintStyle: TextStyle(
                    color: appColors.textSecondary.withValues(alpha: 0.6),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),

                  // Use dense layout and zero content padding
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
            Icon(
              Icons.mic_none_rounded,
              color: appColors.primaryGold,
              size: 24.sp,
            ),
          ],
        ),
      ),
    );
  }
}
