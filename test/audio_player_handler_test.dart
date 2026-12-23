import 'package:flutter_test/flutter_test.dart';
import 'package:just_audio/just_audio.dart';
import 'package:mocktail/mocktail.dart';
import 'package:maxler_player/core/service/audio/impl/audio_player_handler.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/ui_models/radio/radio_station.dart';

class MockAudioPlayer extends Mock implements AudioPlayer {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late MockAudioPlayer mockAudioPlayer;
  late AudioPlayerHandler audioPlayerHandler;

  setUp(() {
    mockAudioPlayer = MockAudioPlayer();
    when(() => mockAudioPlayer.durationStream).thenAnswer((_) => const Stream.empty());
    when(() => mockAudioPlayer.positionStream).thenAnswer((_) => const Stream.empty());
    when(() => mockAudioPlayer.bufferedPositionStream).thenAnswer((_) => const Stream.empty());
    when(() => mockAudioPlayer.playerStateStream).thenAnswer((_) => const Stream.empty());
    when(() => mockAudioPlayer.playing).thenReturn(false);
    when(() => mockAudioPlayer.position).thenReturn(Duration.zero);
    when(() => mockAudioPlayer.bufferedPosition).thenReturn(Duration.zero);
    when(() => mockAudioPlayer.speed).thenReturn(1.0);
    when(() => mockAudioPlayer.play()).thenAnswer((_) async {});
    when(() => mockAudioPlayer.pause()).thenAnswer((_) async {});
    when(() => mockAudioPlayer.seek(any())).thenAnswer((_) async {});
    when(() => mockAudioPlayer.stop()).thenAnswer((_) async {});

    audioPlayerHandler = AudioPlayerHandler(mockAudioPlayer);
  });

  test('updateTrack sets audio mode and broadcasts MediaItem metadata', () async {
    const track = LocalAudioTrack(
      id: 101,
      title: 'Test Symphony',
      artist: 'Composer Test',
      album: 'Test Album',
      durationMs: 240000,
      path: '/path/to/test.mp3',
      fileSize: 5000000,
      fileFormat: 'mp3',
    );

    await audioPlayerHandler.updateTrack(track);

    expect(audioPlayerHandler.activeMode, ActiveMediaMode.audio);
    expect(audioPlayerHandler.mediaItem.value, isNotNull);
    expect(audioPlayerHandler.mediaItem.value!.id, '101');
    expect(audioPlayerHandler.mediaItem.value!.title, 'Test Symphony');
    expect(audioPlayerHandler.mediaItem.value!.artist, 'Composer Test');
    expect(audioPlayerHandler.mediaItem.value!.duration, const Duration(milliseconds: 240000));
  });

  test('attachRadioPlayer sets radio mode and broadcasts station metadata', () async {
    final mockRadioPlayer = MockAudioPlayer();
    when(() => mockRadioPlayer.playerStateStream).thenAnswer((_) => const Stream.empty());
    when(() => mockRadioPlayer.playerState).thenReturn(PlayerState(true, ProcessingState.ready));

    const station = RadioStation(
      id: 'quran_radio',
      name: 'Quran Cairo Radio',
      frequencyKhz: 98200,
    );

    await audioPlayerHandler.attachRadioPlayer(
      station: station,
      radioPlayer: mockRadioPlayer,
    );

    expect(audioPlayerHandler.activeMode, ActiveMediaMode.radio);
    expect(audioPlayerHandler.mediaItem.value, isNotNull);
    expect(audioPlayerHandler.mediaItem.value!.id, 'quran_radio');
    expect(audioPlayerHandler.mediaItem.value!.title, 'Quran Cairo Radio');
    expect(audioPlayerHandler.mediaItem.value!.artist, 'FM Radio • 98.2 MHz');
  });

  test('play, pause, and seek delegate to AudioPlayer when in audio mode', () async {
    await audioPlayerHandler.play();
    verify(() => mockAudioPlayer.play()).called(1);

    await audioPlayerHandler.pause();
    verify(() => mockAudioPlayer.pause()).called(1);

    await audioPlayerHandler.seek(const Duration(seconds: 45));
    verify(() => mockAudioPlayer.seek(const Duration(seconds: 45))).called(1);
  });

  test('skipToNext and skipToPrevious invoke callbacks when set', () async {
    bool nextCalled = false;
    bool prevCalled = false;

    audioPlayerHandler.onSkipToNext = () async {
      nextCalled = true;
    };
    audioPlayerHandler.onSkipToPrevious = () async {
      prevCalled = true;
    };

    await audioPlayerHandler.skipToNext();
    expect(nextCalled, isTrue);

    await audioPlayerHandler.skipToPrevious();
    expect(prevCalled, isTrue);
  });
}
