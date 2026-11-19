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
      // Listen to AppCubit state changes and rebuild UI when state updates.
      child: BlocBuilder<AppCubit, AppState>(
        builder: (context, state) { // providing context and the latest AppState.
          return ScreenUtilInit(
            designSize: const Size(412, 892),
            // Enable minimum text adaptation based on screen density.
            minTextAdapt: true,
            // Enable split screen mode support for multi-window environments.
            splitScreenMode: true,
            builder: (context, child) {
              return MaterialApp.router(
                // Set application title visible in system app switchers.
                title: 'Maxler Player',
                debugShowCheckedModeBanner: false,
                // Apply the active locale specified in the application state.
                locale: state.locale,
                // Apply dark theme, enabling OLED black mode based on app state.
                darkTheme: AppThemes.dark(state.oledBlackMode),
                theme: AppThemes.light,
                themeMode: state.themeMode,
                routerConfig: serviceLocator<GoRouter>(),
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                // list of supported locales available in the application.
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
