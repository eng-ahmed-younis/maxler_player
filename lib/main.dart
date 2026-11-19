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
  // Ensure Flutter's binding is ready before calling platform APIs.
  WidgetsFlutterBinding.ensureInitialized();

  // Flutter API for configuring the operating system’s user interface around your app.control how the system UI looks and behaves.
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  setupServiceLocator();

  final startupManager = serviceLocator<AppStartupManager>();
  final initialRoute = await startupManager.determineInitialRoute();
  serviceLocator.registerSingleton<GoRouter>(createAppRouter(initialRoute));

  final audioHandler = await AudioService.init(
    builder: () => AudioPlayerHandler(serviceLocator<AudioPlayer>()),
    config: const AudioServiceConfig(
      androidNotificationChannelId: 'com.maxler.player.audio',
      androidNotificationChannelName: 'Maxler Music Playback',
      androidNotificationOngoing: true,
      androidStopForegroundOnPause: true,
    ),
  );
  serviceLocator.registerSingleton<AudioPlayerHandler>(audioHandler);

  runApp(const MaxlerApplication());
}
