import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/bloc/online_music_bloc.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/bloc/online_music_event.dart';

class OnlineMusicSearchBar extends StatefulWidget {
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onClear;
  final Duration debounceDuration;

  const OnlineMusicSearchBar({
    super.key,
    required this.controller,
    this.onChanged,
    this.onClear,
    this.debounceDuration = const Duration(milliseconds: 400),
  });

  @override
  State<OnlineMusicSearchBar> createState() => _OnlineMusicSearchBarState();
}

class _OnlineMusicSearchBarState extends State<OnlineMusicSearchBar> {
  Timer? _debounceTimer;

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }

  void _onTextChanged(String text) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(widget.debounceDuration, () {
      if (!mounted) return;
      if (widget.onChanged != null) {
        widget.onChanged!(text);
      } else {
        context.read<OnlineMusicBloc>().add(SearchOnlineTracks(text));
      }
    });
  }

  void _handleClear(BuildContext context) {
    _debounceTimer?.cancel();
    widget.controller.clear();
    if (widget.onClear != null) {
      widget.onClear!();
    } else if (widget.onChanged != null) {
      widget.onChanged!('');
    } else {
      context.read<OnlineMusicBloc>().add(const SearchOnlineTracks(''));
    }
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final appTexts = context.currentLocalizations;

    return Container(
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(
          color: appColors.outline.withValues(alpha: 0.15),
        ),
      ),
      child: TextField(
        controller: widget.controller,
        style: TextStyle(
          color: appColors.textPrimary,
          fontSize: 13.sp,
        ),
        onChanged: _onTextChanged,
        decoration: InputDecoration(
          hintText: appTexts.searchOnlineMusicHint,
          hintStyle: TextStyle(
            color: appColors.textSecondary.withValues(alpha: 0.8),
            fontSize: 13.sp,
          ),
          prefixIcon: Icon(
            Icons.search_rounded,
            color: appColors.primaryGold,
            size: 20.sp,
          ),
          suffixIcon: ValueListenableBuilder<TextEditingValue>(
            valueListenable: widget.controller,
            builder: (context, value, child) {
              if (value.text.isEmpty) {
                return const SizedBox.shrink();
              }

              return IconButton(
                icon: Icon(
                  Icons.close_rounded,
                  color: appColors.primaryGold,
                  size: 18.sp,
                ),
                onPressed: () => _handleClear(context),
              );
            },
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            vertical: 12.h,
            horizontal: 14.w,
          ),
        ),
      ),
    );
  }
}
