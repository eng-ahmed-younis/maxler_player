import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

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
  late final ValueNotifier<bool> _hasTextNotifier;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _hasTextNotifier = ValueNotifier<bool>(widget.controller.text.isNotEmpty);
    widget.controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    widget.controller.removeListener(_onTextChanged);
    _hasTextNotifier.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    final hasText = widget.controller.text.isNotEmpty;
    if (_hasTextNotifier.value != hasText) {
      _hasTextNotifier.value = hasText;
    }
  }

  void _handleChanged(String text) {
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 250), () {
      widget.onChanged(text);
    });
  }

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
              color: appColors.primaryGold.withValues(alpha: 0.8),
              size: 22.sp,
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: TextField(
                controller: widget.controller,
                onChanged: _handleChanged,
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 14.sp,
                  fontWeight: AppFontWeight.medium,
                ),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  focusedErrorBorder: InputBorder.none,
                  filled: false,
                  hintText: context.l10n.searchVideosHint,
                  hintStyle: TextStyle(
                    color: appColors.textSecondary.withValues(alpha: 0.6),
                    fontSize: 14.sp,
                    fontWeight: AppFontWeight.regular,
                  ),
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
            ValueListenableBuilder<bool>(
              valueListenable: _hasTextNotifier,
              builder: (context, hasText, child) {
                if (hasText) {
                  return GestureDetector(
                    onTap: () {
                      widget.controller.clear();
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
                  );
                }
                return Icon(
                  Icons.movie_filter_outlined,
                  color: appColors.primaryGold.withValues(alpha: 0.6),
                  size: 20.sp,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
