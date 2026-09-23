import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class HardwareSignalChainCard extends StatelessWidget {
  final bool bitPerfectEnabled;
  final ValueChanged<bool> onBitPerfectChanged;

  const HardwareSignalChainCard({
    super.key,
    required this.bitPerfectEnabled,
    required this.onBitPerfectChanged,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.l10n;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: appColors.outline.withValues(alpha: 0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.hardware_rounded, color: appColors.primaryGold, size: 20.sp),
                  SizedBox(width: 8.w),
                  Text(
                    l10n.hardwareAndSignalChain,
                    style: TextStyle(
                      color: appColors.textPrimary,
                      fontSize: 16.sp,
                      fontWeight: AppFontWeight.bold,
                    ),
                  ),
                ],
              ),
              Container(
                width: 8.r,
                height: 8.r,
                decoration: BoxDecoration(
                  color: Colors.greenAccent,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(color: Colors.greenAccent.withValues(alpha: 0.6), blurRadius: 6),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Container(
            padding: EdgeInsets.all(12.r),
            decoration: BoxDecoration(
              color: appColors.surfaceContainerLow.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: appColors.outline.withValues(alpha: 0.1)),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(10.r),
                  decoration: BoxDecoration(
                    color: appColors.primaryGold.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Icon(Icons.memory_rounded, color: appColors.primaryGold, size: 24.sp),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ESS Sabre ES9038Q2M',
                        style: TextStyle(
                          color: appColors.textPrimary,
                          fontSize: 15.sp,
                          fontWeight: AppFontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        l10n.usbOtgaAccess,
                        style: TextStyle(
                          color: appColors.textSecondary,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: appColors.primaryGold,
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                  child: Text(
                    l10n.bitPerfectBadge,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 9.sp,
                      fontWeight: AppFontWeight.extraBold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 12.h),
          _buildSignalRow(appColors, l10n.outputPipeline, l10n.directPcmVal),
          SizedBox(height: 8.h),
          _buildSignalRow(appColors, l10n.mixerBypass, l10n.mixerBypassVal),
        ],
      ),
    );
  }

  Widget _buildSignalRow(AppThemeColors appColors, String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: appColors.textSecondary,
            fontSize: 13.sp,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: appColors.textPrimary,
            fontSize: 13.sp,
            fontWeight: AppFontWeight.semiBold,
          ),
        ),
      ],
    );
  }
}
