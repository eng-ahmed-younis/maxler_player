import 'package:audio_service/audio_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:just_audio/just_audio.dart';
import 'package:maxler_player/app/app_startup_manager.dart';
import 'package:maxler_player/app/maxler_app.dart';
import 'package:maxler_player/core/service/audio/impl/audio_player_handler.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/navigation/app_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Configure System Chrome UI & Orientations
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  setupServiceLocator();

  // Fast route determination (< 2ms)
  final startupManager = serviceLocator<AppStartupManager>();
  final initialRoute = await startupManager.determineInitialRoute();
  serviceLocator.registerSingleton<GoRouter>(createAppRouter(initialRoute));

  // Run app immediately for instant startup transition
  runApp(const MaxlerApplication());

  // Initialize AudioService in background without blocking launch
  AudioService.init(
    builder: () => AudioPlayerHandler(serviceLocator<AudioPlayer>()),
    config: const AudioServiceConfig(
      androidNotificationChannelId: 'com.maxler.player.audio',
      androidNotificationChannelName: 'Maxler Music Playback',
      androidNotificationOngoing: true,
      androidStopForegroundOnPause: true,
    ),
  ).then((audioHandler) {
    if (!serviceLocator.isRegistered<AudioPlayerHandler>()) {
      serviceLocator.registerSingleton<AudioPlayerHandler>(audioHandler);
    }
  });
}
