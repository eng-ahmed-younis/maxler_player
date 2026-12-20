import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/widgets/bouncy_pressable.dart';

class VaultLocationData {
  final String title;
  final String subtitle;
  final IconData icon;

  const VaultLocationData({
    required this.title,
    required this.subtitle,
    required this.icon,
  });
}

class HomeVaultLocationsSection extends StatelessWidget {
  final List<VaultLocationData>? customVaults;
  final ValueChanged<VaultLocationData>? onVaultTap;

  const HomeVaultLocationsSection({
    super.key,
    this.customVaults,
    this.onVaultTap,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    final defaultVaults = [
      VaultLocationData(
        title: context.currentLocalizations.internalStorage,
        subtitle: context.currentLocalizations.internalStorageDesc,
        icon: Icons.phone_android_rounded,
      ),
      VaultLocationData(
        title: context.currentLocalizations.microSdCard,
        subtitle: context.currentLocalizations.microSdCardDesc,
        icon: Icons.sd_card_rounded,
      ),
      VaultLocationData(
        title: context.currentLocalizations.downloadsFolder,
        subtitle: context.currentLocalizations.downloadsFolderDesc,
        icon: Icons.folder_special_rounded,
      ),
      VaultLocationData(
        title: context.currentLocalizations.audiobooksPodcasts,
        subtitle: context.currentLocalizations.audiobooksPodcastsDesc,
        icon: Icons.graphic_eq_rounded,
      ),
    ];

    final items = customVaults ?? defaultVaults;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.currentLocalizations.vaultLocations,
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.3,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                decoration: BoxDecoration(
                  color: appColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(
                    color: appColors.outline.withValues(alpha: 0.15),
                  ),
                ),
                child: Text(
                  context.currentLocalizations.mountedCount(items.length.toString()),
                  style: TextStyle(
                    color: appColors.textSecondary,
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisExtent: 112.h,
              crossAxisSpacing: 12.w,
              mainAxisSpacing: 12.h,
            ),
            itemBuilder: (context, index) {
              final vault = items[index];
              return BouncyPressable(
                onTap: () => onVaultTap?.call(vault),
                child: _buildVaultCard(context, appColors, vault),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildVaultCard(
    BuildContext context,
    AppThemeColors appColors,
    VaultLocationData item,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(
          color: appColors.outline.withValues(alpha: 0.12),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(18.r),
        child: InkWell(
          onTap: () => onVaultTap?.call(item),
          borderRadius: BorderRadius.circular(18.r),
          child: Padding(
            padding: EdgeInsets.all(14.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Top Row: Vault Icon Container & Green Active Status Indicator Dot
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 36.r,
                      height: 36.r,
                      decoration: BoxDecoration(
                        color: appColors.surfaceContainer,
                        borderRadius: BorderRadius.circular(10.r),
                        border: Border.all(
                          color: appColors.outline.withValues(alpha: 0.15),
                          width: 1,
                        ),
                      ),
                      child: Center(
                        child: Icon(
                          item.icon,
                          color: appColors.textPrimary,
                          size: 19.sp,
                        ),
                      ),
                    ),

                    // Active Storage Status Indicator Badge
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 3.h),
                      decoration: BoxDecoration(
                        color: appColors.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 6.r,
                            height: 6.r,
                            decoration: BoxDecoration(
                              color: appColors.success,
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            'READY',
                            style: TextStyle(
                              color: appColors.textSecondary,
                              fontSize: 9.sp,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                // Bottom Titles
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: appColors.textPrimary,
                        fontSize: 13.5.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      item.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: appColors.textSecondary,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
