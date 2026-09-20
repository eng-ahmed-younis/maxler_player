import 'package:injectable/injectable.dart';
import 'package:go_router/go_router.dart';
import 'package:just_audio/just_audio.dart';
import 'package:on_audio_query/on_audio_query.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:maxler_player/core/database/app_database.dart';
import '../navigation/app_router.dart';

@module
abstract class RegisterModule {
  @lazySingleton
  GoRouter get router => createAppRouter();

  @lazySingleton
  SharedPreferencesAsync get sharedPreferencesAsync => SharedPreferencesAsync();

  @lazySingleton
  OnAudioQuery get onAudioQuery => OnAudioQuery();

  @lazySingleton
  AudioPlayer get audioPlayer => AudioPlayer();

  @lazySingleton
  AppDatabase get appDatabase => AppDatabase();
}
