import 'package:audio_service/audio_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';
import 'package:maxler_player/app/maxler_app.dart';
import 'package:maxler_player/core/service/audio/impl/audio_player_handler.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  setupServiceLocator();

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
