import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:maxler_player/app/maxler_app.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  setupServiceLocator();

  runApp(const MaxlerApplication());
}
