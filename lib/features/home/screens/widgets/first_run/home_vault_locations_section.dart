import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/rtl_context_extension.dart';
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
    final isRtl = context.isRtl;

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
        icon: Icons.file_download_outlined,
      ),
      VaultLocationData(
        title: context.currentLocalizations.audiobooksPodcasts,
        subtitle: context.currentLocalizations.audiobooksPodcastsDesc,
        icon: Icons.menu_book_rounded,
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
              Text(
                context.currentLocalizations.mountedCount(items.length.toString()),
                style: TextStyle(
                  color: appColors.primaryGold,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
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
              mainAxisExtent: 106.h,
              crossAxisSpacing: 12.w,
              mainAxisSpacing: 12.h,
            ),
            itemBuilder: (context, index) {
              final vault = items[index];
              return BouncyPressable(
                onTap: () => onVaultTap?.call(vault),
                child: _buildVaultCard(context, appColors, vault, isRtl),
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
    bool isRtl,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: appColors.outline.withValues(alpha: 0.12),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16.r),
        child: InkWell(
          onTap: () => onVaultTap?.call(item),
          borderRadius: BorderRadius.circular(16.r),
          child: Padding(
            padding: EdgeInsets.all(12.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 32.r,
                      height: 32.r,
                      decoration: BoxDecoration(
                        color: appColors.surfaceContainer,
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(
                          color: appColors.primaryGold.withValues(alpha: 0.25),
                          width: 1,
                        ),
                      ),
                      child: Icon(
                        item.icon,
                        color: appColors.primaryGold,
                        size: 18.sp,
                      ),
                    ),
                    Icon(
                      isRtl ? Icons.arrow_back_rounded : Icons.arrow_forward_rounded,
                      color: appColors.textSecondary.withValues(alpha: 0.7),
                      size: 18.sp,
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: appColors.textPrimary,
                        fontSize: 13.sp,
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
                        fontWeight: FontWeight.w400,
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
