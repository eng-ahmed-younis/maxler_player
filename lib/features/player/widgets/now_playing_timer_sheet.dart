import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class NowPlayingTimerSheet extends StatefulWidget {
  final ValueChanged<String>? onTimerSelected;

  const NowPlayingTimerSheet({
    super.key,
    this.onTimerSelected,
  });

  static Future<void> show(
    BuildContext context, {
    ValueChanged<String>? onTimerSelected,
  }) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => NowPlayingTimerSheet(
        onTimerSelected: onTimerSelected,
      ),
    );
  }

  @override
  State<NowPlayingTimerSheet> createState() => _NowPlayingTimerSheetState();
}

class _NowPlayingTimerSheetState extends State<NowPlayingTimerSheet> {
  String _selectedOption = '30 min';

  final List<String> _timerOptions = [
    'Off',
    '15 min',
    '30 min',
    '45 min',
    '60 min',
    'End of Current Track',
  ];

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        border: Border.all(
          color: appColors.primaryGold.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 12.h),
          Container(
            width: 36.w,
            height: 4.h,
            decoration: BoxDecoration(
              color: appColors.outline.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
          SizedBox(height: 16.h),

          Row(
            children: [
              Icon(
                Icons.nightlight_round_outlined,
                color: appColors.primaryGold,
                size: 24.sp,
              ),
              SizedBox(width: 10.w),
              Text(
                'Sleep Timer',
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: AppFontWeight.bold,
                ),
              ),
            ],
          ),
          Divider(
            color: appColors.outline.withValues(alpha: 0.1),
            height: 20.h,
          ),

          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _timerOptions.length,
            separatorBuilder: (context, index) => SizedBox(height: 4.h),
            itemBuilder: (context, index) {
              final option = _timerOptions[index];
              final isSelected = option == _selectedOption;

              return Container(
                decoration: BoxDecoration(
                  color: isSelected
                      ? appColors.primaryGold.withValues(alpha: 0.12)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: ListTile(
                  onTap: () {
                    setState(() {
                      _selectedOption = option;
                    });
                    widget.onTimerSelected?.call(option);
                    Navigator.pop(context);
                  },
                  title: Text(
                    option,
                    style: TextStyle(
                      color: isSelected
                          ? appColors.primaryGold
                          : appColors.textPrimary,
                      fontSize: 14.sp,
                      fontWeight:
                          isSelected ? AppFontWeight.bold : AppFontWeight.medium,
                    ),
                  ),
                  trailing: isSelected
                      ? Icon(
                          Icons.check_circle_rounded,
                          color: appColors.primaryGold,
                          size: 20.sp,
                        )
                      : null,
                ),
              );
            },
          ),
          SizedBox(height: 24.h),
        ],
      ),
    );
  }
}
