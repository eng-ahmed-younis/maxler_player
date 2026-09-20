import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';

class AboutFeaturesCard extends StatelessWidget {
  final AppThemeColors appColors;

  const AboutFeaturesCard({super.key, required this.appColors});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(28.w),
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(28.r),
        border: Border.all(
          color: appColors.primaryGold.withValues(alpha: 0.25),
          width: 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                  color: appColors.primaryGold.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(Icons.auto_awesome_rounded, color: appColors.primaryGold, size: 22.sp),
              ),
              SizedBox(width: 14.w),
              Expanded(
                child: Text(
                  'Acoustic Craftsmanship & Architecture',
                  style: TextStyle(
                    color: appColors.textPrimary,
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          _buildFeatureItem(
            icon: Icons.headphones_rounded,
            title: 'Lossless Audio Engine',
            subtitle: 'Direct hardware rendering for FLAC, ALAC, DSD, and 32-bit / 384kHz masters.',
          ),
          SizedBox(height: 16.h),
          _buildFeatureItem(
            icon: Icons.movie_filter_rounded,
            title: 'Cinema Vault & HDR',
            subtitle: 'Dolby Vision & 4K offline playback with zero-latency buffer management.',
          ),
          SizedBox(height: 16.h),
          _buildFeatureItem(
            icon: Icons.shield_rounded,
            title: '100% Offline Privacy',
            subtitle: 'Zero cloud telemetry. Your media library stays securely on your device storage.',
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureItem({required IconData icon, required String title, required String subtitle}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(10.r),
          decoration: BoxDecoration(
            color: appColors.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: appColors.outline.withValues(alpha: 0.15)),
          ),
          child: Icon(icon, color: appColors.primaryGold, size: 20.sp),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                subtitle,
                style: TextStyle(
                  color: appColors.textSecondary,
                  fontSize: 13.5.sp,
                  height: 1.4,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
