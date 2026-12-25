import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/constants/more/more_options.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/widgets/app_back_button.dart';
import 'package:maxler_player/core/widgets/bouncy_pressable.dart';
import 'package:maxler_player/core/widgets/fade_slide_in.dart';
import 'package:maxler_player/features/more/widgets/more_item_card.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  void _handleBackNavigation(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.currentLocalizations;
    final moreItemsGroup = MoreOptions.getItems(l10n);

    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          _handleBackNavigation(context);
        }
      },
      child: Scaffold(
        backgroundColor: appColors.background,
        appBar: AppBar(
          backgroundColor: appColors.background,
          elevation: 0,
          scrolledUnderElevation: 0,
          leading: AppBackButton(
            onPressed: () => _handleBackNavigation(context),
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
                    l10n.customUtilitiesAndModules.toUpperCase(),
                    style: TextStyle(
                      color: appColors.textSecondary,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                SizedBox(height: 14.h),

                // Render list of custom items with staggered animations and bouncy pressables
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: moreItemsGroup.length,
                  separatorBuilder: (context, index) => SizedBox(height: 12.h),
                  itemBuilder: (context, index) {
                    final item = moreItemsGroup[index];
                    final disableAnim = MediaQuery.disableAnimationsOf(context);

                    final cardWidget = BouncyPressable(
                      onTap: () => context.push(item.route),
                      child: MoreItemCard(
                        key: ValueKey(item.route),
                        item: item,
                        onTap: () => context.push(item.route),
                      ),
                    );

                    if (disableAnim) {
                      return cardWidget;
                    }

                    return FadeSlideIn(
                      delay: Duration(milliseconds: 70 * index),
                      duration: const Duration(milliseconds: 350),
                      offset: const Offset(0, 0.1),
                      child: cardWidget,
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
