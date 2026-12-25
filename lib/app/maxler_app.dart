import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/app/cubit/app_cubit.dart';
import 'package:maxler_player/app/cubit/app_state.dart';
import 'package:maxler_player/core/service/audio/api/audio_player_service.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/navigation/external_media_bridge.dart';
import 'package:maxler_player/core/service/navigation/external_media_channel.dart';
import 'package:maxler_player/core/theme/app_theme.dart';

import '../core/l10n/app_localizations.dart';

final class MaxlerApplication extends StatefulWidget {
  const MaxlerApplication({super.key});

  @override
  State<MaxlerApplication> createState() => _MaxlerApplicationState();
}

class _MaxlerApplicationState extends State<MaxlerApplication> {
  late final _router = serviceLocator<GoRouter>();
  ExternalMediaBridge? _mediaBridge;
  late final AppLifecycleListener _audioLifecycle;

  @override
  void initState() {
    super.initState();
    _audioLifecycle = AppLifecycleListener(onHide: () {
      if (serviceLocator.isRegistered<AudioPlayerService>()) {
        unawaited(serviceLocator<AudioPlayerService>().savePlaybackPosition());
      }
    });

    // Enable external media handling only on Android and iOS.
    if (!kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.android ||
            defaultTargetPlatform == TargetPlatform.iOS)) {

      // Wait until the first frame is rendered before initializing
      // the external media bridge to avoid premature navigation.
      WidgetsBinding.instance.addPostFrameCallback((_) async {

        // Load the shared MethodChannel configuration used by
        // Flutter and the native platform.
        final contract = await ExternalMediaChannel.load();

        // Ensure the widget is still mounted after the asynchronous
        // configuration loading completes.
        if (mounted) {

          // Initialize the bridge, register native media listeners,
          // and check for pending media received during cold start.
          _mediaBridge = ExternalMediaBridge(_router, contract)..start();
        }
      });
    }
  }


  @override
  void dispose() {
    _audioLifecycle.dispose();
    _mediaBridge?.dispose();
    super.dispose();
  }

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
                darkTheme: AppThemes.dark(state.oledBlackMode, state.palette),
                theme: AppThemes.lightFor(state.palette),
                themeMode: state.themeMode,
                routerConfig: _router,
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
