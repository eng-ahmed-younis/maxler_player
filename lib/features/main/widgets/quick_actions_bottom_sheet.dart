import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/rtl_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/features/player/widgets/now_playing_eq_sheet.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class QuickActionsBottomSheet extends StatelessWidget {
  const QuickActionsBottomSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => const QuickActionsBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.l10n;
    final isRtl = context.isRtl;

    final actions = [
      _QuickActionItem(
        icon: Icons.favorite_rounded,
        title: l10n.favorites,
        subtitle: isRtl ? 'خزينة أغانيك المفضلة' : 'Lossless Favorites Vault',
        color: appColors.primaryGold,
        onTap: () {
          Navigator.pop(context);
          context.push(AppRoutes.favorites);
        },
      ),
      _QuickActionItem(
        icon: Icons.local_fire_department_rounded,
        title: l10n.heavyRotation,
        subtitle: isRtl ? 'الأغاني الأكثر تشغيلاً' : 'Most played tracks ranking',
        color: const Color(0xFFFF6B00),
        onTap: () {
          Navigator.pop(context);
          context.push(AppRoutes.mostPlayed);
        },
      ),
      _QuickActionItem(
        icon: Icons.bolt_rounded,
        title: l10n.recentlyAdded,
        subtitle: isRtl ? 'أحدث الإضافات المفهرسة' : 'Latest added audio files',
        color: appColors.primaryGold,
        onTap: () {
          Navigator.pop(context);
          context.push(AppRoutes.recentlyAdded);
        },
      ),
      _QuickActionItem(
        icon: Icons.graphic_eq_rounded,
        title: l10n.hiResLossless,
        subtitle: isRtl ? '24-بت / 96 كيلوهرتز+ صوت نقي' : '24-Bit / 96kHz+ PCM stream',
        color: appColors.primaryGold,
        onTap: () {
          Navigator.pop(context);
          context.push(AppRoutes.hiRes);
        },
      ),
      _QuickActionItem(
        icon: Icons.history_rounded,
        title: l10n.historyTitle,
        subtitle: isRtl ? 'سجل الاستماع والمشاهدة' : 'Recently played songs & videos',
        color: appColors.primaryGold,
        onTap: () {
          Navigator.pop(context);
          context.push(AppRoutes.history);
        },
      ),
      _QuickActionItem(
        icon: Icons.tune_rounded,
        title: l10n.precisionGraphicEq,
        subtitle: isRtl ? 'معادل صوتي ١٠ نطاقات' : '10-Band graphic equalizer',
        color: appColors.primaryGold,
        onTap: () {
          Navigator.pop(context);
          NowPlayingEqSheet.show(context);
        },
      ),
      _QuickActionItem(
        icon: Icons.refresh_rounded,
        title: l10n.rescanStorage,
        subtitle: isRtl ? 'إعادة فهرسة ملفات الجهاز' : 'Re-index device audio & videos',
        color: appColors.primaryGold,
        onTap: () {
          Navigator.pop(context);
          context.read<HomeBloc>().add(const HomeEvent.scanDeviceStorage());
        },
      ),
    ];

    return Container(
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
        border: Border.all(
          color: appColors.primaryGold.withValues(alpha: 0.25),
          width: 1,
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 20.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Drag Handle
              Center(
                child: Container(
                  width: 38.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: appColors.outline.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              SizedBox(height: 16.h),

              // Sheet Header Title
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(8.r),
                    decoration: BoxDecoration(
                      color: appColors.primaryGold.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.widgets_rounded,
                      color: appColors.primaryGold,
                      size: 22.sp,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Text(
                    isRtl ? 'اختصارات سريعة' : 'Quick Actions & Vaults',
                    style: TextStyle(
                      color: appColors.textPrimary,
                      fontSize: 18.sp,
                      fontWeight: AppFontWeight.extraBold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),

              // Grid of Quick Actions
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: actions.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisExtent: 72.h,
                  crossAxisSpacing: 10.w,
                  mainAxisSpacing: 10.h,
                ),
                itemBuilder: (context, index) {
                  final action = actions[index];
                  return Container(
                    decoration: BoxDecoration(
                      color: appColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(
                        color: appColors.outline.withValues(alpha: 0.12),
                      ),
                    ),
                    child: Material(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(16.r),
                      child: InkWell(
                        onTap: action.onTap,
                        borderRadius: BorderRadius.circular(16.r),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
                          child: Row(
                            children: [
                              Container(
                                width: 36.r,
                                height: 36.r,
                                decoration: BoxDecoration(
                                  color: action.color.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                                child: Center(
                                  child: Icon(
                                    action.icon,
                                    color: action.color,
                                    size: 20.sp,
                                  ),
                                ),
                              ),
                              SizedBox(width: 10.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      action.title,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: appColors.textPrimary,
                                        fontSize: 12.5.sp,
                                        fontWeight: AppFontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(height: 1.h),
                                    Text(
                                      action.subtitle,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: appColors.textSecondary,
                                        fontSize: 10.sp,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickActionItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _QuickActionItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });
}
