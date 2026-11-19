import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_order.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_type.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class AudioSortBottomSheetResult {
  // hold one of two types [Date Added, Title, Artist, Album, Duration, File Size]
  final AudioSortType sortType;
  // can hole one of two types [Ascending, Descending]
  final AudioSortOrder sortOrder;

  const AudioSortBottomSheetResult({
    required this.sortType,
    required this.sortOrder,
  });
}

class AudioSortBottomSheet extends StatefulWidget {
  final AudioSortType initialSortType;
  final AudioSortOrder initialSortOrder;

  const AudioSortBottomSheet({
    super.key,
    required this.initialSortType,
    required this.initialSortOrder,
  });

  static Future<AudioSortBottomSheetResult?> show({
    required BuildContext context,
    required AudioSortType currentSortType,
    required AudioSortOrder currentSortOrder,
  }) {
    // this bottom sheet return one of two data null? if user dismiss and not select any thing
    // or AudioSortBottomSheetResult
    return showModalBottomSheet<AudioSortBottomSheetResult>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      enableDrag: true,
      isDismissible: true,
      useSafeArea: true,
      builder: (context) => AudioSortBottomSheet(
        initialSortType: currentSortType,
        initialSortOrder: currentSortOrder,
      ),
    );
  }

  @override
  State<AudioSortBottomSheet> createState() => _AudioSortBottomSheetState();
}

class _AudioSortBottomSheetState extends State<AudioSortBottomSheet> {
  late AudioSortType _selectedSortType;
  late AudioSortOrder _selectedSortOrder;

  @override
  void initState() {
    super.initState();
    _selectedSortType = widget.initialSortType;
    _selectedSortOrder = widget.initialSortOrder;
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF161512),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        border: Border.all(
          color: appColors.primaryGold.withValues(alpha: 0.25),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.6),
            blurRadius: 24,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 16.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Smooth Drag Handle Bar
              Center(
                child: Container(
                  width: 38.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: appColors.outline.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              SizedBox(height: 14.h),

              // Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.sort_rounded,
                        color: appColors.primaryGold,
                        size: 22.sp,
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        context.currentLocalizations.sortAudioLibrary,
                        style: TextStyle(
                          color: appColors.textPrimary,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.close_rounded,
                      color: appColors.textSecondary,
                      size: 22.sp,
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              SizedBox(height: 14.h),

              // Section 1: Sort Order (Ascending / Descending)
              Text(
                context.currentLocalizations.sortOrder,
                style: TextStyle(
                  color: appColors.primaryGold,
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.1,
                ),
              ),
              SizedBox(height: 8.h),
              Row(
                children: AudioSortOrder.values.map((order) {
                  final isSelected = _selectedSortOrder == order;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedSortOrder = order;
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        curve: Curves.easeInOut,
                        margin: EdgeInsets.only(
                          right: order == AudioSortOrder.ascending ? 8.w : 0,
                          left: order == AudioSortOrder.descending ? 8.w : 0,
                        ),
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? appColors.primaryGold.withValues(alpha: 0.18)
                              : appColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: isSelected
                                ? appColors.primaryGold
                                : appColors.outline.withValues(alpha: 0.15),
                            width: isSelected ? 1.5 : 1,
                          ),
                        ),
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                order == AudioSortOrder.ascending
                                    ? Icons.arrow_upward_rounded
                                    : Icons.arrow_downward_rounded,
                                color: isSelected
                                    ? appColors.primaryGold
                                    : appColors.textSecondary,
                                size: 16.sp,
                              ),
                              SizedBox(width: 6.w),
                              Text(
                                order.getLocalizedName(context.currentLocalizations),
                                style: TextStyle(
                                  color: isSelected
                                      ? appColors.primaryGold
                                      : appColors.textPrimary,
                                  fontSize: 13.sp,
                                  fontWeight: isSelected
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              SizedBox(height: 20.h),

              // Section 2: Sort Criteria (AudioSortType)
              Text(
                context.currentLocalizations.sortCriteria,
                style: TextStyle(
                  color: appColors.primaryGold,
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.1,
                ),
              ),
              SizedBox(height: 8.h),
              ...AudioSortType.values.map((type) {
                final isSelected = _selectedSortType == type;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedSortType = type;
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeInOut,
                    margin: EdgeInsets.only(bottom: 8.h),
                    padding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 12.h,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? appColors.surfaceContainer
                          : appColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: isSelected
                            ? appColors.primaryGold.withValues(alpha: 0.6)
                            : appColors.outline.withValues(alpha: 0.1),
                        width: isSelected ? 1.5 : 1,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          type.getLocalizedName(context.currentLocalizations),
                          style: TextStyle(
                            color: isSelected
                                ? appColors.textPrimary
                                : appColors.textSecondary,
                            fontSize: 14.sp,
                            fontWeight: isSelected
                                ? FontWeight.w700
                                : FontWeight.w500,
                          ),
                        ),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: 20.r,
                          height: 20.r,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isSelected
                                ? appColors.primaryGold
                                : Colors.transparent,
                            border: Border.all(
                              color: isSelected
                                  ? appColors.primaryGold
                                  : appColors.outline.withValues(alpha: 0.4),
                              width: 1.5,
                            ),
                          ),
                          child: isSelected
                              ? Icon(
                                  Icons.check_rounded,
                                  color: Colors.black,
                                  size: 14.sp,
                                )
                              : null,
                        ),
                      ],
                    ),
                  ),
                );
              }),
              SizedBox(height: 20.h),

              // Smooth Apply Button
              Container(
                width: double.infinity,
                height: 52.h,
                decoration: BoxDecoration(
                  color: appColors.primaryGold,
                  borderRadius: BorderRadius.circular(26.r),
                  boxShadow: [
                    BoxShadow(
                      color: appColors.primaryGold.withValues(alpha: 0.25),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(26.r),
                  child: InkWell(
                    onTap: () {
                      Navigator.of(context).pop(
                        AudioSortBottomSheetResult(
                          sortType: _selectedSortType,
                          sortOrder: _selectedSortOrder,
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(26.r),
                    child: Center(
                      child: Text(
                        context.currentLocalizations.applySort,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
