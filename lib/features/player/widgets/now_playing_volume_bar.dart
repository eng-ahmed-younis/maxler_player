import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class NowPlayingVolumeBar extends StatefulWidget {
  final double volume;
  final ValueChanged<double>? onVolumeChanged;

  const NowPlayingVolumeBar({
    super.key,
    this.volume = 1.0,
    this.onVolumeChanged,
  });

  @override
  State<NowPlayingVolumeBar> createState() => _NowPlayingVolumeBarState();
}

class _NowPlayingVolumeBarState extends State<NowPlayingVolumeBar> {
  double _lastNonZeroVolume = 0.8;

  IconData _getVolumeIcon(double vol) {
    if (vol <= 0.001) return Icons.volume_off_rounded;
    if (vol < 0.5) return Icons.volume_down_rounded;
    return Icons.volume_up_rounded;
  }

  void _toggleMute() {
    if (widget.volume > 0.001) {
      _lastNonZeroVolume = widget.volume;
      widget.onVolumeChanged?.call(0.0);
    } else {
      widget.onVolumeChanged?.call(_lastNonZeroVolume);
    }
  }

  String _formatVolumeBadge(double vol) {
    if (vol <= 0.001) return 'MUTED';
    final percentage = (vol * 100).round();
    if (percentage >= 100) return '100% MAX';
    return '$percentage%';
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final currentVol = widget.volume.clamp(0.0, 1.0);
    final isUnmuted = currentVol > 0.001;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 6.h),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: appColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(
            color: isUnmuted
                ? appColors.primaryGold.withValues(alpha: 0.3)
                : appColors.outline.withValues(alpha: 0.15),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
            if (isUnmuted)
              BoxShadow(
                color: appColors.primaryGold.withValues(alpha: 0.08),
                blurRadius: 16,
                spreadRadius: 1,
              ),
          ],
        ),
        child: Row(
          children: [
            // Speaker Icon Badge Button
            GestureDetector(
              onTap: _toggleMute,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 34.r,
                height: 34.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isUnmuted
                      ? appColors.primaryGold.withValues(alpha: 0.15)
                      : appColors.surfaceContainer,
                  border: Border.all(
                    color: isUnmuted
                        ? appColors.primaryGold
                        : appColors.outline.withValues(alpha: 0.2),
                    width: 1.2,
                  ),
                ),
                child: Center(
                  child: Icon(
                    _getVolumeIcon(currentVol),
                    color: isUnmuted
                        ? appColors.primaryGold
                        : appColors.textSecondary,
                    size: 18.sp,
                  ),
                ),
              ),
            ),
            SizedBox(width: 8.w),

            // Volume Slider Bar
            Expanded(
              child: SliderTheme(
                data: SliderThemeData(
                  trackHeight: 4.h,
                  activeTrackColor: appColors.primaryGold,
                  inactiveTrackColor: appColors.surfaceContainerHigh,
                  thumbColor: appColors.primaryGold,
                  thumbShape: RoundSliderThumbShape(
                    enabledThumbRadius: 7.r,
                    elevation: 3,
                  ),
                  overlayColor: appColors.primaryGold.withValues(alpha: 0.2),
                  overlayShape: RoundSliderOverlayShape(overlayRadius: 16.r),
                ),
                child: Slider(
                  value: currentVol,
                  onChanged: (val) {
                    if (val > 0.001) {
                      _lastNonZeroVolume = val;
                    }
                    widget.onVolumeChanged?.call(val);
                  },
                ),
              ),
            ),
            SizedBox(width: 8.w),

            // Premium Volume Percentage Badge
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 5.h),
              decoration: BoxDecoration(
                color: isUnmuted
                    ? appColors.primaryGold.withValues(alpha: 0.15)
                    : appColors.surfaceContainer,
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(
                  color: isUnmuted
                      ? appColors.primaryGold.withValues(alpha: 0.4)
                      : appColors.outline.withValues(alpha: 0.2),
                  width: 0.8,
                ),
              ),
              child: Text(
                _formatVolumeBadge(currentVol),
                style: TextStyle(
                  color: isUnmuted
                      ? appColors.primaryGold
                      : appColors.textSecondary,
                  fontSize: 10.sp,
                  fontWeight: AppFontWeight.extraBold,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
