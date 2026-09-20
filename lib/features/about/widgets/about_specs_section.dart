import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';

class AboutSpecsSection extends StatelessWidget {
  final AppThemeColors appColors;

  const AboutSpecsSection({
    super.key,
    required this.appColors,
  });

  @override
  Widget build(BuildContext context) {
    final specs = [
      _SpecItem(
        icon: Icons.graphic_eq_rounded,
        title: 'Bit-Perfect DSP Engine',
        subtitle: 'Bypasses Android OS resamplers for native DAC sampling rates',
      ),
      _SpecItem(
        icon: Icons.security_rounded,
        title: 'Offline Sanctuary',
        subtitle: '100% private local vault. Zero cloud sync or telemetry tracking',
      ),
      _SpecItem(
        icon: Icons.audio_file_rounded,
        title: 'Lossless Codec Suite',
        subtitle: 'Native playback for 24-bit/192kHz FLAC, DSD, WAV & 4K HDR',
      ),
      _SpecItem(
        icon: Icons.tune_rounded,
        title: 'Precision 10-Band EQ',
        subtitle: 'Floating-point audio filters with phase-calibrated tone control',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Text(
            'ENGINE & ARCHITECTURE',
            style: TextStyle(
              color: appColors.primaryGold,
              fontSize: 14.sp,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.4,
            ),
          ),
        ),
        SizedBox(height: 14.h),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: specs.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14.w,
            mainAxisSpacing: 14.h,
            childAspectRatio: 1.08,
          ),
          itemBuilder: (context, index) {
            final spec = specs[index];
            return Container(
              padding: EdgeInsets.all(18.r),
              decoration: BoxDecoration(
                color: appColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(22.r),
                border: Border.all(
                  color: appColors.outline.withValues(alpha: 0.15),
                  width: 1.2,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40.r,
                    height: 40.r,
                    decoration: BoxDecoration(
                      color: appColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: appColors.primaryGold.withValues(alpha: 0.35),
                        width: 1.2,
                      ),
                    ),
                    child: Icon(
                      spec.icon,
                      color: appColors.primaryGold,
                      size: 22.sp,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    spec.title,
                    style: TextStyle(
                      color: appColors.textPrimary,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w700,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    spec.subtitle,
                    style: TextStyle(
                      color: appColors.textSecondary,
                      fontSize: 12.sp,
                      height: 1.35,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

class _SpecItem {
  final IconData icon;
  final String title;
  final String subtitle;

  const _SpecItem({
    required this.icon,
    required this.title,
    required this.subtitle,
  });
}
