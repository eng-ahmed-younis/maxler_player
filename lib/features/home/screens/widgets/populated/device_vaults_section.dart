import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class VaultItemData {
  final String title;
  final String subtitle;
  final IconData icon;

  const VaultItemData({
    required this.title,
    required this.subtitle,
    required this.icon,
  });
}

class DeviceVaultsSection extends StatelessWidget {
  final List<VaultItemData>? customVaults;
  final ValueChanged<VaultItemData>? onVaultTap;

  const DeviceVaultsSection({
    super.key,
    this.customVaults,
    this.onVaultTap,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    final defaultVaults = [
      VaultItemData(
        title: context.currentLocalizations.hiResFlacs,
        subtitle: context.currentLocalizations.tracksCount('648'),
        icon: Icons.graphic_eq_rounded,
      ),
      VaultItemData(
        title: context.currentLocalizations.moviesAndShows,
        subtitle: context.currentLocalizations.filesAndSize('18', '52 GB'),
        icon: Icons.movie_outlined,
      ),
      VaultItemData(
        title: context.currentLocalizations.recordings,
        subtitle: context.currentLocalizations.filesCount('42'),
        icon: Icons.videocam_outlined,
      ),
      VaultItemData(
        title: context.currentLocalizations.favorites,
        subtitle: context.currentLocalizations.tracksCount('128'),
        icon: Icons.favorite_border_rounded,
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
              Row(
                children: [
                  Icon(
                    Icons.folder_open_rounded,
                    color: appColors.primaryGold,
                    size: 22.sp,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    context.currentLocalizations.deviceStorageAndVaults,
                    style: TextStyle(
                      color: appColors.textPrimary,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              Text(
                context.currentLocalizations.directAccess,
                style: TextStyle(
                  color: appColors.primaryGold,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.1,
                ),
              ),
            ],
          ),
          SizedBox(height: 14.h),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisExtent: 80.h,
              crossAxisSpacing: 12.w,
              mainAxisSpacing: 12.h,
            ),
            itemBuilder: (context, index) {
              final vault = items[index];
              return _buildVaultCard(context, appColors, vault);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildVaultCard(
    BuildContext context,
    AppThemeColors appColors,
    VaultItemData item,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: appColors.outline.withValues(alpha: 0.1),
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
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
            child: Row(
              children: [
                Container(
                  width: 44.r,
                  height: 44.r,
                  decoration: BoxDecoration(
                    color: appColors.surfaceContainer,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: appColors.primaryGold.withValues(alpha: 0.2),
                      width: 1,
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      item.icon,
                      color: appColors.primaryGold,
                      size: 22.sp,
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
                        item.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: appColors.textPrimary,
                          fontSize: 14.sp,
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
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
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
  }
}
