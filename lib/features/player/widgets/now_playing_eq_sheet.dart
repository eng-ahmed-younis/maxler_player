import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class NowPlayingEqSheet extends StatefulWidget {
  const NowPlayingEqSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => const NowPlayingEqSheet(),
    );
  }

  @override
  State<NowPlayingEqSheet> createState() => _NowPlayingEqSheetState();
}

class _NowPlayingEqSheetState extends State<NowPlayingEqSheet> {
  bool _isEqEnabled = true;
  String _selectedPreset = 'EQ Bass+';

  final List<String> _presets = [
    'EQ Bass+',
    'Vocal Boost',
    'Acoustic',
    'Flat',
    'Treble Boost',
    'Custom',
  ];

  final Map<String, double> _bandValues = {
    '60Hz': 0.7,
    '230Hz': 0.5,
    '910Hz': 0.3,
    '3.6kHz': 0.4,
    '14kHz': 0.6,
  };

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

          // Header Switch Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.graphic_eq_rounded,
                    color: appColors.primaryGold,
                    size: 24.sp,
                  ),
                  SizedBox(width: 10.w),
                  Text(
                    'Precision 10-Band EQ & DSP',
                    style: TextStyle(
                      color: appColors.textPrimary,
                      fontSize: 16.sp,
                      fontWeight: AppFontWeight.bold,
                    ),
                  ),
                ],
              ),
              Switch(
                value: _isEqEnabled,
                onChanged: (val) {
                  setState(() {
                    _isEqEnabled = val;
                  });
                },
                activeThumbColor: appColors.primaryGold,
              ),
            ],
          ),
          SizedBox(height: 12.h),

          // Preset Chips Row
          SizedBox(
            height: 38.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _presets.length,
              separatorBuilder: (context, index) => SizedBox(width: 8.w),
              itemBuilder: (context, index) {
                final preset = _presets[index];
                final isSelected = preset == _selectedPreset;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedPreset = preset;
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? appColors.primaryGold
                          : appColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        color: isSelected
                            ? appColors.primaryGold
                            : appColors.outline.withValues(alpha: 0.2),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      preset,
                      style: TextStyle(
                        color: isSelected ? Colors.black : appColors.textPrimary,
                        fontSize: 12.sp,
                        fontWeight:
                            isSelected ? AppFontWeight.extraBold : AppFontWeight.medium,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 24.h),

          // Vertical Equalizer Bands Sliders
          Opacity(
            opacity: _isEqEnabled ? 1.0 : 0.4,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: _bandValues.entries.map((entry) {
                return Column(
                  children: [
                    Text(
                      '${(entry.value * 12 - 6).toStringAsFixed(1)}dB',
                      style: TextStyle(
                        color: appColors.primaryGold,
                        fontSize: 10.sp,
                        fontWeight: AppFontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    SizedBox(
                      height: 120.h,
                      child: RotatedBox(
                        quarterTurns: 3,
                        child: SliderTheme(
                          data: SliderThemeData(
                            trackHeight: 4.h,
                            activeTrackColor: appColors.primaryGold,
                            inactiveTrackColor: appColors.surfaceContainerHigh,
                            thumbColor: appColors.primaryGold,
                            thumbShape:
                                RoundSliderThumbShape(enabledThumbRadius: 6.r),
                          ),
                          child: Slider(
                            value: entry.value,
                            onChanged: _isEqEnabled
                                ? (val) {
                                    setState(() {
                                      _bandValues[entry.key] = val;
                                      _selectedPreset = 'Custom';
                                    });
                                  }
                                : null,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      entry.key,
                      style: TextStyle(
                        color: appColors.textSecondary,
                        fontSize: 11.sp,
                        fontWeight: AppFontWeight.semiBold,
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
          SizedBox(height: 28.h),
        ],
      ),
    );
  }
}
