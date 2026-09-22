import 'package:injectable/injectable.dart';
import 'package:just_audio/just_audio.dart';
import 'package:on_audio_query/on_audio_query.dart';

@module
abstract class AudioModule {
  @lazySingleton
  AudioPlayer get audioPlayer => AudioPlayer();

  @lazySingleton
  OnAudioQuery get onAudioQuery => OnAudioQuery();
}
