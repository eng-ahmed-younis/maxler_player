import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/widgets/app_back_button.dart';
import 'package:maxler_player/core/widgets/network_signal_icon.dart';

class OnlineMusicTopBar extends StatelessWidget implements PreferredSizeWidget {
  const OnlineMusicTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final appTexts = context.currentLocalizations;

    return AppBar(
      backgroundColor: appColors.background,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: AppBackButton(
        onPressed: () {
          if (context.canPop()) {
            context.pop();
          } else {
            context.go(AppRoutes.home);
          }
        },
      ),
      title: Text(
        appTexts.onlineMusicTitle,
        style: TextStyle(
          color: appColors.textPrimary,
          fontSize: 20.sp,
          fontWeight: FontWeight.w800,
        ),
      ),
      centerTitle: true,
      actions: [
        const NetworkSignalIcon(),
        SizedBox(width: 16.w),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight.h);
}
