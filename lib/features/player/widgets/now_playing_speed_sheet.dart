import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/service/audio/api/audio_player_service.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class NowPlayingSpeedSheet extends StatefulWidget {
  final ValueChanged<double>? onSpeedSelected;

  const NowPlayingSpeedSheet({
    super.key,
    this.onSpeedSelected,
  });

  static Future<void> show(
    BuildContext context, {
    ValueChanged<double>? onSpeedSelected,
  }) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => NowPlayingSpeedSheet(
        onSpeedSelected: onSpeedSelected,
      ),
    );
  }

  @override
  State<NowPlayingSpeedSheet> createState() => _NowPlayingSpeedSheetState();
}

class _NowPlayingSpeedSheetState extends State<NowPlayingSpeedSheet> {
  late double _currentSpeed;
  final AudioPlayerService _audioPlayerService = serviceLocator<AudioPlayerService>();

  final List<double> _speedPresets = [
    0.5,
    0.75,
    1.0,
    1.25,
    1.5,
    1.75,
    2.0,
    2.5,
    3.0,
  ];

  @override
  void initState() {
    super.initState();
    _currentSpeed = _audioPlayerService.speed;
  }

  void _applySpeed(double newSpeed) {
    setState(() {
      _currentSpeed = newSpeed;
    });
    _audioPlayerService.setSpeed(newSpeed);
    widget.onSpeedSelected?.call(newSpeed);
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        border: Border.all(
          color: appColors.outline.withValues(alpha: 0.15),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.speed_rounded,
                    color: appColors.primaryGold,
                    size: 24.sp,
                  ),
                  SizedBox(width: 10.w),
                  Text(
                    context.currentLocalizations.playbackSpeed,
                    style: TextStyle(
                      color: appColors.textPrimary,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: appColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: appColors.outline.withValues(alpha: 0.2),
                  ),
                ),
                child: Text(
                  '${_currentSpeed.toStringAsFixed(_currentSpeed.truncateToDouble() == _currentSpeed ? 1 : 2)}x',
                  style: TextStyle(
                    color: appColors.primaryGold,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          Divider(
            color: appColors.outline.withValues(alpha: 0.1),
            height: 24.h,
          ),

          // Speed Slider
          SliderTheme(
            data: SliderThemeData(
              trackHeight: 4.h,
              activeTrackColor: appColors.primaryGold,
              inactiveTrackColor: appColors.surfaceContainerHigh,
              thumbColor: appColors.primaryGold,
              thumbShape: RoundSliderThumbShape(enabledThumbRadius: 8.r),
              overlayColor: appColors.primaryGold.withValues(alpha: 0.2),
            ),
            child: Slider(
              value: _currentSpeed,
              min: 0.25,
              max: 3.0,
              divisions: 11,
              onChanged: (val) {
                _applySpeed((val * 4).roundToDouble() / 4);
              },
            ),
          ),

          SizedBox(height: 12.h),

          // Speed Preset Chips Wrap
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            alignment: WrapAlignment.center,
            children: _speedPresets.map((preset) {
              final isSelected = (_currentSpeed - preset).abs() < 0.01;

              return InkWell(
                onTap: () => _applySpeed(preset),
                borderRadius: BorderRadius.circular(16.r),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? appColors.primaryGold
                        : appColors.surfaceContainer,
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(
                      color: isSelected
                          ? appColors.primaryGold
                          : appColors.outline.withValues(alpha: 0.15),
                    ),
                  ),
                  child: Text(
                    preset == 1.0
                        ? context.currentLocalizations.speedNormal
                        : '${preset}x',
                    style: TextStyle(
                      color: isSelected ? Colors.black : appColors.textPrimary,
                      fontSize: 12.5.sp,
                      fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          SizedBox(height: 24.h),
        ],
      ),
    );
  }
}
