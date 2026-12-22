import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/l10n/app_localizations.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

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
  String _selectedOptionKey = '30min';

  final List<String> _timerOptionKeys = [
    'off',
    '15min',
    '30min',
    '45min',
    '60min',
    'end_of_track',
  ];

  String _getOptionLabel(AppLocalizations l10n, String key) {
    return switch (key) {
      'off' => l10n.timerOff,
      '15min' => l10n.timer15Min,
      '30min' => l10n.timer30Min,
      '45min' => l10n.timer45Min,
      '60min' => l10n.timer60Min,
      'end_of_track' => l10n.timerEndOfTrack,
      _ => key,
    };
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.currentLocalizations;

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
                l10n.sleepTimer(''),
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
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
            itemCount: _timerOptionKeys.length,
            separatorBuilder: (context, index) => SizedBox(height: 4.h),
            itemBuilder: (context, index) {
              final optionKey = _timerOptionKeys[index];
              final label = _getOptionLabel(l10n, optionKey);
              final isSelected = optionKey == _selectedOptionKey;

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
                      _selectedOptionKey = optionKey;
                    });
                    widget.onTimerSelected?.call(label);
                    Navigator.pop(context);
                  },
                  title: Text(
                    label,
                    style: TextStyle(
                      color: isSelected
                          ? appColors.primaryGold
                          : appColors.textPrimary,
                      fontSize: 14.sp,
                      fontWeight:
                          isSelected ? FontWeight.w700 : FontWeight.w500,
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
