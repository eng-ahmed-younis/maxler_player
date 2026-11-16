import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class VideoSearchBar extends StatefulWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback? onClear;

  const VideoSearchBar({
    super.key,
    required this.controller,
    required this.onChanged,
    this.onClear,
  });

  @override
  State<VideoSearchBar> createState() => _VideoSearchBarState();
}

class _VideoSearchBarState extends State<VideoSearchBar> {
  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final hasText = widget.controller.text.isNotEmpty;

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
              color: appColors.primaryGold.withValues(alpha: 0.8),
              size: 22.sp,
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: TextField(
                controller: widget.controller,
                onChanged: (text) {
                  setState(() {});
                  widget.onChanged(text);
                },
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  focusedErrorBorder: InputBorder.none,
                  filled: false,
                  hintText: context.currentLocalizations.searchVideosHint,
                  hintStyle: TextStyle(
                    color: appColors.textSecondary.withValues(alpha: 0.6),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
            if (hasText)
              GestureDetector(
                onTap: () {
                  widget.controller.clear();
                  setState(() {});
                  widget.onChanged('');
                  widget.onClear?.call();
                },
                child: Padding(
                  padding: EdgeInsets.only(left: 8.w),
                  child: Icon(
                    Icons.close_rounded,
                    color: appColors.textSecondary,
                    size: 20.sp,
                  ),
                ),
              )
            else
              Icon(
                Icons.movie_filter_outlined,
                color: appColors.primaryGold.withValues(alpha: 0.6),
                size: 20.sp,
              ),
          ],
        ),
      ),
    );
  }
}
