import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class HomeCraftsmanshipPrinciplesCard extends StatelessWidget {
  const HomeCraftsmanshipPrinciplesCard({super.key});

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    final principles = [
      context.l10n.principle1,
      context.l10n.principle2,
      context.l10n.principle3,
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              appColors.surfaceContainerLow,
              appColors.surfaceContainer.withValues(alpha: 0.8),
            ],
          ),
          borderRadius: BorderRadius.circular(22.r),
          border: Border.all(
            color: appColors.primaryGold.withValues(alpha: 0.3),
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: appColors.primaryGold.withValues(alpha: 0.08),
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22.r),
          child: Stack(
            children: [
              // Decorative background gold glow accent
              Positioned(
                top: -40,
                right: -40,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: appColors.primaryGold.withValues(alpha: 0.1),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(20.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 48.r,
                          height: 48.r,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                appColors.primaryGold.withValues(alpha: 0.25),
                                appColors.surfaceContainer,
                              ],
                            ),
                            borderRadius: BorderRadius.circular(14.r),
                            border: Border.all(
                              color: appColors.primaryGold.withValues(alpha: 0.5),
                              width: 1.2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: appColors.primaryGold.withValues(alpha: 0.2),
                                blurRadius: 10,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.security_rounded,
                            color: appColors.primaryGold,
                            size: 24.sp,
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context.l10n.craftsmanshipPrinciplesTitle,
                                style: TextStyle(
                                  color: appColors.textPrimary,
                                  fontSize: 17.sp,
                                  fontWeight: AppFontWeight.extraBold,
                                  letterSpacing: -0.3,
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                context.l10n.craftsmanshipSubtitle,
                                style: TextStyle(
                                  color: appColors.textSecondary,
                                  fontSize: 13.sp,
                                  fontWeight: AppFontWeight.medium,
                                  height: 1.35,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h),
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: principles.length,
                      separatorBuilder: (context, index) => SizedBox(height: 12.h),
                      itemBuilder: (context, index) {
                        final text = principles[index];
                        return Container(
                          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
                          decoration: BoxDecoration(
                            color: appColors.surface.withValues(alpha: 0.6),
                            borderRadius: BorderRadius.circular(14.r),
                            border: Border.all(
                              color: appColors.outline.withValues(alpha: 0.1),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(top: 1.h),
                                child: Icon(
                                  Icons.verified_rounded,
                                  color: appColors.primaryGold,
                                  size: 18.sp,
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: Text(
                                  text,
                                  style: TextStyle(
                                    color: appColors.textPrimary,
                                    fontSize: 14.sp,
                                    fontWeight: AppFontWeight.semiBold,
                                    height: 1.4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
