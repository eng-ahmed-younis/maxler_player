import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/constants/more/more_options.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/more/widgets/more_item_card.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.currentLocalizations;
    final items = MoreOptions.getItems(l10n);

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
              Icons.arrow_back_rounded,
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
            l10n.moreTitle,
            style: TextStyle(
              color: appColors.textPrimary,
              fontSize: 20.sp,
              fontWeight: FontWeight.w800,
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
                    l10n.customUtilitiesAndModules,
                    style: TextStyle(
                      color: appColors.primaryGold,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                SizedBox(height: 14.h),

                // Render list of custom items using MoreItemCard
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: items.length,
                  separatorBuilder: (context, index) => SizedBox(height: 12.h),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return MoreItemCard(
                      item: item,
                      onTap: () => context.push(item.route),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
