import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/app/cubit/app_cubit.dart';
import 'package:maxler_player/app/cubit/app_state.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/theme/app_theme.dart';

import '../core/l10n/app_localizations.dart';

final class MaxlerApplication extends StatelessWidget {
  const MaxlerApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => serviceLocator<AppCubit>(),
      child: BlocBuilder<AppCubit, AppState>(
        builder: (context, state) {
          return ScreenUtilInit(
            designSize: const Size(412, 892),
            minTextAdapt: true,
            splitScreenMode: true,
            builder: (context, child) {
              return MaterialApp.router(
                title: 'Maxler Player',
                debugShowCheckedModeBanner: false,
                locale: state.locale,
                // theme
                darkTheme: AppThemes.dark(state.oledBlackMode),
                theme: AppThemes.light,
                themeMode: state.themeMode,
                // navigator
                routerConfig: serviceLocator<GoRouter>(),
                // localization
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                builder: (context, child) => child ?? const SizedBox.shrink(),
              );
            },
          );
        },
      ),
    );
  }
}
