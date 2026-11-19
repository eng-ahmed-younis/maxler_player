import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';

// radio_app_bar.dart: Implemented PreferredSizeWidget so it can be passed
// safely into Scaffold(appBar: ...).
class RadioAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final IconData? leadingIcon;
  final VoidCallback? onLeadingIconPressed;
  final AppThemeColors appColors;

  const RadioAppBar({
    super.key,
    required this.title,
    this.leadingIcon,
    this.onLeadingIconPressed,
    required this.appColors,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: appColors.background,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: IconButton(
        icon: Icon(
          leadingIcon ?? Icons.arrow_back_rounded,
          color: appColors.textPrimary,
          size: 22.sp,
        ),
        onPressed: onLeadingIconPressed,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: appColors.textPrimary,
          fontSize: 20.sp,
          fontWeight: FontWeight.w800,
        ),
      ),
      centerTitle: true,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight.h);
}
