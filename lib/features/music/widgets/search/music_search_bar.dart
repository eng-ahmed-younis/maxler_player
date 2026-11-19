import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/widgets/marquee_text.dart';

class MusicSearchBar extends StatefulWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const MusicSearchBar({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  @override
  State<MusicSearchBar> createState() => _MusicSearchBarState();
}

class _MusicSearchBarState extends State<MusicSearchBar> {
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onTextControllerChanged);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onTextControllerChanged);
    super.dispose();
  }

  // This listener performs 3 key actions when text changes:
  // 1. Executes _onTextControllerChanged() whenever TextEditingController text is updated.
  // 2. Checks if (mounted) to verify the widget is still active in the Widget Tree (not disposed).
  // 3. Triggers setState(() {}) to rebuild the widget and update the UI (showing/hiding the marquee hint).
  void _onTextControllerChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final isTextEmpty = widget.controller.text.isEmpty;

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
              child: Stack(
                alignment: Alignment.centerLeft,
                children: [
                  // Animated Marquee Hint Text when TextField is empty
                  if (isTextEmpty)
                    // widget that enable child not receive any touch or click and not deliver it to child
                    IgnorePointer(
                      child: SizedBox(
                        width: double.infinity,
                        height: 22.h,
                        child: MarqueeText(
                          text: context.currentLocalizations.searchTracksHint,
                          style: TextStyle(
                            color: appColors.textSecondary.withValues(alpha: 0.6),
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  TextField(
                    controller: widget.controller,
                    onChanged: widget.onChanged,
                    style: TextStyle(
                      color: appColors.textPrimary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                    decoration: const InputDecoration(
                      // Remove default border line
                      border: InputBorder.none,
                      // Remove enabled state border line
                      enabledBorder: InputBorder.none,
                      // Remove focused state border outline
                      focusedBorder: InputBorder.none,
                      // Remove disabled state border line
                      disabledBorder: InputBorder.none,
                      // Remove error state border line
                      errorBorder: InputBorder.none,
                      // Remove focused error state border line
                      focusedErrorBorder: InputBorder.none,
                      // Disable default background color filling
                      filled: false,
                      // Enable compact layout height
                      isDense: true,
                      // Remove default internal text padding
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 2.w),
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
