import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/constants/release_links.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/rtl_context_extension.dart';

class AboutQuickActions extends StatelessWidget {
  final AppThemeColors appColors;
  final ValueChanged<String> onActionTap;

  const AboutQuickActions({
    super.key,
    required this.appColors,
    required this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    final isRtl = context.isRtl;
    final l10n = context.currentLocalizations;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Text(
            l10n.communityAndSupport,
            style: TextStyle(
              color: appColors.textSecondary,
              fontSize: 13.sp,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.4,
            ),
          ),
        ),
        SizedBox(height: 14.h),
        Container(
          decoration: BoxDecoration(
            color: appColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(
              color: appColors.outline.withValues(alpha: 0.15),
              width: 1,
            ),
          ),
          child: Column(
            children: [
              if (ReleaseLinks.download.isNotEmpty) ...[
                _buildTile(
                  context: context,
                  isRtl: isRtl,
                  icon: Icons.star_outline_rounded,
                  title: l10n.rateAndReview,
                  subtitle: l10n.rateAndReviewSub,
                  onTap: () => onActionTap(ReleaseLinks.download),
                ),
                _buildDivider(),
              ],
              if (ReleaseLinks.support.isNotEmpty) ...[
                _buildTile(
                  context: context,
                  isRtl: isRtl,
                  icon: Icons.bug_report_outlined,
                  title: l10n.reportIssue,
                  subtitle: l10n.reportIssueSub,
                  onTap: () => onActionTap(ReleaseLinks.support),
                ),
                _buildDivider(),
              ],
              _buildTile(
                context: context,
                isRtl: isRtl,
                icon: Icons.shield_outlined,
                title: l10n.privacyPolicy,
                subtitle: l10n.privacyPolicySub,
                onTap: () {
                  if (ReleaseLinks.privacy.isNotEmpty) {
                    onActionTap(ReleaseLinks.privacy);
                    return;
                  }
                  showAboutDialog(
                    context: context,
                    applicationName: 'Maxler Player',
                    children: [Text(l10n.privacyLocalDisclosure)],
                  );
                },
              ),
              if (ReleaseLinks.website.isNotEmpty) ...[
                _buildDivider(),
                _buildTile(
                  context: context,
                  isRtl: isRtl,
                  icon: Icons.language_rounded,
                  title: l10n.officialWebsite,
                  subtitle: ReleaseLinks.website,
                  onTap: () => onActionTap(ReleaseLinks.website),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTile({
    required BuildContext context,
    required bool isRtl,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        child: Row(
          children: [
            Container(
              width: 44.r,
              height: 44.r,
              decoration: BoxDecoration(
                color: appColors.surfaceContainer,
                borderRadius: BorderRadius.circular(14.r),
                border: Border.all(
                  color: appColors.outline.withValues(alpha: 0.15),
                  width: 1,
                ),
              ),
              child: Icon(icon, color: appColors.textPrimary, size: 22.sp),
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
                  SizedBox(height: 3.h),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: appColors.textSecondary,
                      fontSize: 12.5.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              isRtl
                  ? Icons.arrow_back_ios_rounded
                  : Icons.arrow_forward_ios_rounded,
              color: appColors.textSecondary.withValues(alpha: 0.6),
              size: 15.sp,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      thickness: 1,
      color: appColors.outline.withValues(alpha: 0.1),
      indent: 20.w,
      endIndent: 20.w,
    );
  }
}
