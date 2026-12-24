import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:just_audio/just_audio.dart';
import 'package:maxler_player/core/l10n/app_localizations.dart';
import 'package:maxler_player/core/service/audio/api/audio_player_service.dart';
import 'package:maxler_player/core/service/audio/impl/audio_player_service_impl.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';
import 'package:maxler_player/core/service/media/video_resume_store.dart';
import 'package:maxler_player/core/theme/app_theme.dart';
import 'package:maxler_player/core/widgets/audio_track_artwork.dart';
import 'package:maxler_player/features/main/widgets/main_mini_player.dart';
import 'package:mocktail/mocktail.dart';
import 'package:on_audio_query/on_audio_query.dart' show ArtworkType;
import 'package:shared_preferences/shared_preferences.dart';

class MockPlaybackPlayer extends Mock implements AudioPlayer {}

class MockMiniPlayerService extends Mock implements AudioPlayerService {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() {
    registerFallbackValue(
      AudioSource.uri(Uri.parse('https://example.test/test')),
    );
  });

  test(
    'Successful playback keeps mute and exposes the selected queue',
    () async {
      final player = MockPlaybackPlayer();
      final playback = Completer<void>();
      when(player.pause).thenAnswer((_) async {});
      when(() => player.setAudioSource(any())).thenAnswer((_) async => null);
      when(() => player.playing).thenReturn(true);
      when(() => player.volume).thenReturn(0);
      when(() => player.positionStream)
          .thenAnswer((_) => Stream.value(const Duration(milliseconds: 100)));
      when(player.play).thenAnswer((_) => playback.future);

      final service = AudioPlayerServiceImpl(player);
      await service.playTrack(_first, queue: [_first, _second]);

      expect(service.currentTrack, _first);
      expect(service.queue, [_first, _second]);
      verifyNever(() => player.setVolume(any()));
      playback.complete();
    },
  );

  test(
    'A source that fails to open is not published as the current track',
    () async {
      final player = MockPlaybackPlayer();
      when(player.pause).thenAnswer((_) async {});
      when(() => player.setAudioSource(any()))
          .thenThrow(StateError('Unavailable'));
      final service = AudioPlayerServiceImpl(player);

      await expectLater(service.playTrack(_first), throwsStateError);

      expect(service.currentTrack, isNull);
      expect(service.queue, isEmpty);
      verifyNever(player.play);
    },
  );

  test('Video progress is persisted and removed near the end', () async {
    SharedPreferences.setMockInitialValues({});
    const duration = Duration(minutes: 2);
    const position = Duration(seconds: 35);
    await VideoResumeStore.save(_video, position: position, duration: duration);
    expect(await VideoResumeStore.positionFor(_video), position);

    await VideoResumeStore.save(_video, position: duration, duration: duration);
    expect(await VideoResumeStore.positionFor(_video), isNull);
  });

  testWidgets('Mini player updates elapsed time after a seek', (tester) async {
    final player = MockMiniPlayerService();
    final positions = StreamController<Duration>.broadcast();
    final durations = StreamController<Duration?>.broadcast();
    const track = LocalAudioTrack(
      id: -1,
      title: 'Test',
      artist: 'Artist',
      album: 'Album',
      durationMs: 0,
      path: 'https://example.test/track',
      fileSize: 0,
      fileFormat: 'mp3',
    );
    when(() => player.currentTrack).thenReturn(track);
    when(() => player.positionStream).thenAnswer((_) => positions.stream);
    when(() => player.durationStream).thenAnswer((_) => durations.stream);
    serviceLocator.registerSingleton<AudioPlayerService>(player);
    addTearDown(() async {
      await serviceLocator.unregister<AudioPlayerService>();
      await positions.close();
      await durations.close();
    });
    await tester.pumpWidget(
      ScreenUtilInit(
        builder: (_, _) => MaterialApp(
          theme: AppThemes.light,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(
            body: MainMiniPlayer(hasActiveTrack: true, activeTrack: track),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    durations.add(const Duration(seconds: 90));
    positions.add(const Duration(seconds: 28));
    await tester.pumpAndSettle();
    expect(find.text('0:28 / 1:30'), findsOneWidget);

    positions.add(const Duration(seconds: 65));
    await tester.pumpAndSettle();
    expect(find.text('1:05 / 1:30'), findsOneWidget);
  });

  testWidgets(
    'MediaStore artwork falls back from track to album to placeholder',
    (tester) async {
      const channel = MethodChannel('com.lucasjosino.on_audio_query');
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      final calls = <MethodCall>[];
      messenger.setMockMethodCallHandler(channel, (call) async {
        calls.add(call);
        return null;
      });
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

      const track = LocalAudioTrack(
        id: 42,
        title: 'Test',
        artist: 'Artist',
        album: 'Album',
        albumId: 84,
        durationMs: 1000,
        path: '/test-media/track.mp3',
        fileSize: 1,
        fileFormat: 'mp3',
        albumArtUri: 'content://media/external/audio/media/42',
      );
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: AudioTrackArtwork(
              track: track,
              size: 44,
              placeholder: Text('No artwork'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(calls.map((call) => call.method), everyElement('queryArtwork'));
      final albumStart = calls.indexWhere(
        (call) => call.arguments['type'] == ArtworkType.ALBUM.index,
      );
      expect(albumStart, greaterThan(0));
      expect(
        calls.take(albumStart).map((call) => call.arguments['id']),
        everyElement(42),
      );
      expect(
        calls.skip(albumStart).map((call) => call.arguments['id']),
        everyElement(84),
      );
      expect(find.text('No artwork'), findsOneWidget);
    },
  );
}

const _first = LocalAudioTrack(
  id: 1,
  title: 'First',
  artist: 'Artist',
  album: 'Album',
  durationMs: 1000,
  path: 'https://example.test/first.mp3',
  fileSize: 0,
  fileFormat: 'mp3',
);
const _second = LocalAudioTrack(
  id: 2,
  title: 'Second',
  artist: 'Artist',
  album: 'Album',
  durationMs: 1000,
  path: 'https://example.test/second.mp3',
  fileSize: 0,
  fileFormat: 'mp3',
);
const _video = LocalVideoFile(
  id: 'video',
  title: 'Video',
  durationMs: 120000,
  path: '/test-media/video.mp4',
  fileSize: 0,
  resolution: '',
  mimeType: 'video/mp4',
);
