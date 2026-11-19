import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/widgets/marquee_text.dart';

class RadioSearchBar extends StatefulWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const RadioSearchBar({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  @override
  State<RadioSearchBar> createState() => _RadioSearchBarState();
}

class _RadioSearchBarState extends State<RadioSearchBar> {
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

  void _onTextControllerChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final isTextEmpty = widget.controller.text.isEmpty;

    return Container(
      height: 50.h,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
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
                if (isTextEmpty)
                  IgnorePointer(
                    child: SizedBox(
                      width: double.infinity,
                      height: 22.h,
                      child: MarqueeText(
                        text: context.currentLocalizations.searchRadioStationsHint,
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
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    focusedErrorBorder: InputBorder.none,
                    filled: false,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
          ),
          if (!isTextEmpty) ...[
            GestureDetector(
              onTap: () {
                widget.controller.clear();
                widget.onChanged('');
              },
              child: Icon(
                Icons.close_rounded,
                color: appColors.textSecondary,
                size: 20.sp,
              ),
            ),
          ] else ...[
            SizedBox(width: 2.w),
            Icon(
              Icons.radio_rounded,
              color: appColors.primaryGold,
              size: 22.sp,
            ),
          ],
        ],
      ),
    );
  }
}
