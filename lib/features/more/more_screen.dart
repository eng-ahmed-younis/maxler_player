import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/helpers/helpers.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/rtl_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/theme/maxler_typography.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final isRtl = context.isRtl;

    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          if (context.canPop()) {
            context.pop();
          } else {
            context.go(AppRoutes.home);
          }
        }
      },
      child: Scaffold(
        backgroundColor: appColors.background,
        appBar: AppBar(
          backgroundColor: appColors.background,
          elevation: 0,
          scrolledUnderElevation: 0,
          leading: IconButton(
            icon: Icon(
              isRtl ? Icons.arrow_forward_rounded : Icons.arrow_back_rounded,
              color: appColors.textPrimary,
              size: 22.sp,
            ),
            onPressed: () {
              if (context.canPop()) {
                context.pop();
              } else {
                context.go(AppRoutes.home);
              }
            },
          ),
          title: Text(
            isRtl ? 'المزيد' : 'More',
            style: MaxlerTypography.headlineSemiBold20(appColors.textPrimary).copyWith(
              fontWeight: AppFontWeight.extraBold,
            ),
          ),
          centerTitle: true,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Section Title
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  child: Text(
                    isRtl ? 'أدوات وموديولات مخصصة' : 'CUSTOM UTILITIES & MODULES',
                    style: MaxlerTypography.bodyRegular12(appColors.primaryGold).copyWith(
                      fontWeight: AppFontWeight.extraBold,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                verticalSpacing(14),

                // 1. Download Manager Single Card
                _buildDownloadManagerCard(context, appColors, isRtl),

                verticalSpacing(16),

                // 2. Future Module Reserved Slot Card
                _buildFutureSlotCard(appColors, isRtl),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDownloadManagerCard(
    BuildContext context,
    AppThemeColors appColors,
    bool isRtl,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: appColors.primaryGold.withValues(alpha: 0.35),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: appColors.primaryGold.withValues(alpha: 0.1),
            blurRadius: 16,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20.r),
        child: InkWell(
          onTap: () {
            UiHelper.showSnackBar(
              context,
              message: isRtl
                  ? 'فتح مدير التنزيلات...'
                  : 'Opening Download Manager...',
              icon: Icons.download_rounded,
            );
          },
          borderRadius: BorderRadius.circular(20.r),
          child: Padding(
            padding: EdgeInsets.all(16.r),
            child: Row(
              children: [
                // Download Icon Emblem Badge
                Container(
                  width: 52.r,
                  height: 52.r,
                  decoration: BoxDecoration(
                    color: appColors.surfaceContainer,
                    borderRadius: BorderRadius.circular(14.r),
                    border: Border.all(
                      color: appColors.primaryGold.withValues(alpha: 0.4),
                      width: 1.2,
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.download_for_offline_rounded,
                      color: appColors.primaryGold,
                      size: 28.sp,
                    ),
                  ),
                ),
                horizontalSpacing(14),

                // Title & Subtitle Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              isRtl ? 'مدير التنزيلات' : 'Download Manager',
                              style: MaxlerTypography.titleSemiBold16(appColors.textPrimary).copyWith(
                                fontWeight: AppFontWeight.extraBold,
                              ),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 3.h,
                            ),
                            decoration: BoxDecoration(
                              color: appColors.primaryGold.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(6.r),
                              border: Border.all(
                                color: appColors.primaryGold.withValues(alpha: 0.3),
                                width: 0.8,
                              ),
                            ),
                            child: Text(
                              isRtl ? '٠ نشط • جاهز' : '0 Active • Ready',
                              style: MaxlerTypography.labelMedium10(appColors.primaryGold).copyWith(
                                fontWeight: AppFontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      verticalSpacing(4),
                      Text(
                        isRtl
                            ? 'إدارة تنزيلات الوسائط، طابور وسرعة التنزيل'
                            : 'Manage offline media downloads, queue & progress',
                        style: MaxlerTypography.bodyRegular12(appColors.textSecondary).copyWith(
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
                horizontalSpacing(10),

                // Directional Chevron
                Icon(
                  isRtl ? Icons.chevron_left_rounded : Icons.chevron_right_rounded,
                  color: appColors.textSecondary,
                  size: 22.sp,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFutureSlotCard(AppThemeColors appColors, bool isRtl) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: appColors.outline.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.add_circle_outline_rounded,
            color: appColors.textSecondary.withValues(alpha: 0.5),
            size: 22.sp,
          ),
          SizedBox(width: 12.w),
          Text(
            isRtl
                ? 'مساحة مخصصة لإضافة الموديولات القادمة'
                : 'Slot reserved for future modules',
            style: MaxlerTypography.bodyRegular12(appColors.textSecondary.withValues(alpha: 0.6)).copyWith(
              fontWeight: AppFontWeight.medium,
            ),
          ),
        ],
      ),
    );
  }
}
