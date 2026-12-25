import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/l10n/app_localizations.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

enum SleepTimerOption {
  off(null),
  fifteen(Duration(minutes: 15)),
  thirty(Duration(minutes: 30)),
  fortyFive(Duration(minutes: 45)),
  sixty(Duration(minutes: 60)),
  endOfTrack(null);

  const SleepTimerOption(this.duration);
  final Duration? duration;

  String label(AppLocalizations l10n) => switch (this) {
    off => l10n.timerOff,
    fifteen => l10n.timer15Min,
    thirty => l10n.timer30Min,
    fortyFive => l10n.timer45Min,
    sixty => l10n.timer60Min,
    endOfTrack => l10n.timerEndOfTrack,
  };
}

class NowPlayingTimerSheet extends StatelessWidget {
  const NowPlayingTimerSheet({super.key, this.selected});

  final SleepTimerOption? selected;

  static Future<SleepTimerOption?> show(
    BuildContext context, {
    required SleepTimerOption? selected,
  }) {
    return showModalBottomSheet<SleepTimerOption>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => NowPlayingTimerSheet(selected: selected),
    );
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
                l10n.playerSleepTimerLabel,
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
            itemCount: SleepTimerOption.values.length,
            separatorBuilder: (context, index) => SizedBox(height: 4.h),
            itemBuilder: (context, index) {
              final option = SleepTimerOption.values[index];
              final label = option.label(l10n);
              final isSelected = option == selected;

              return Container(
                decoration: BoxDecoration(
                  color: isSelected
                      ? appColors.primaryGold.withValues(alpha: 0.12)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: ListTile(
                  onTap: () => Navigator.pop(context, option),
                  title: Text(
                    label,
                    style: TextStyle(
                      color: isSelected
                          ? appColors.primaryGold
                          : appColors.textPrimary,
                      fontSize: 14.sp,
                      fontWeight: isSelected
                          ? FontWeight.w700
                          : FontWeight.w500,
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
