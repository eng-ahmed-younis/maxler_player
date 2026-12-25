import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/l10n/app_localizations.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/theme/app_theme.dart';
import 'package:maxler_player/features/more/play_media_link_screen.dart';
import 'package:maxler_player/features/videos/video_player_screen.dart';

void main() {
  testWidgets('video errors show readable actions on a small Arabic screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    const video = LocalVideoFile(
      id: 'unreadable',
      title: 'Video',
      durationMs: 0,
      path: 'file://invalid.example/video.mp4?invalid=true',
      fileSize: 0,
      resolution: '',
      mimeType: 'video/mp4',
    );
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(412, 892),
        builder: (_, _) => MaterialApp(
          theme: AppThemes.dark(),
          locale: const Locale('ar'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const VideoPlayerScreen(videoFile: video),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final l10n = AppLocalizations.of(
      tester.element(find.byType(VideoPlayerScreen)),
    )!;
    expect(find.text(l10n.unableToPlayVideo), findsOneWidget);
    expect(find.text(l10n.videoInaccessible), findsOneWidget);
    expect(find.text(l10n.goBack), findsOneWidget);
    expect(find.text(l10n.retry), findsOneWidget);
    expect(find.textContaining('invalid.example'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('YouTube links offer an external action in manual video mode', (
    tester,
  ) async {
    await _render(tester);
    await tester.tap(find.widgetWithText(ChoiceChip, 'Video'));
    for (final link in [
      'https://www.youtube.com/watch?v=example',
      'https://youtu.be/example',
      'https://youtube.com/shorts/example',
      'https://www.youtube-nocookie.com/embed/example',
    ]) {
      await tester.enterText(find.byType(TextFormField), link);
      await tester.pumpAndSettle();
      expect(find.text('Open in YouTube'), findsOneWidget);
      expect(find.text('Play Stream'), findsNothing);
      expect(find.text('Play from a link'), findsOneWidget);
    }
  });

  testWidgets('detects a video link and preserves its signed query', (
    tester,
  ) async {
    await _render(tester);
    const link = 'https://example.test/clip.MP4?token=a%2Bb&part=1';
    await tester.enterText(find.byType(TextFormField), link);
    await tester.tap(find.text('Play Stream'));
    await tester.pumpAndSettle();

    expect(find.text('${AppRoutes.externalVideo}: $link'), findsOneWidget);
  });

  testWidgets('requires a type for ambiguous streams and rejects file URLs', (
    tester,
  ) async {
    await _render(tester);
    final field = find.byType(TextFormField);
    final play = find.text('Play Stream');
    await tester.enterText(field, 'file:///sdcard/song.mp3');
    await tester.tap(play);
    await tester.pumpAndSettle();
    expect(
      find.text('Enter a valid HTTP or HTTPS media link.'),
      findsOneWidget,
    );

    const link = 'https://example.test/live';
    await tester.enterText(field, link);
    await tester.tap(play);
    await tester.pumpAndSettle();
    expect(
      find.text('Choose Audio or Video to open this link.'),
      findsOneWidget,
    );

    await tester.tap(find.widgetWithText(ChoiceChip, 'Audio'));
    await tester.tap(play);
    await tester.pumpAndSettle();
    expect(find.text('${AppRoutes.externalAudio}: $link'), findsOneWidget);
  });
}

Future<void> _render(WidgetTester tester) async {
  final router = GoRouter(
    initialLocation: AppRoutes.playMediaLink,
    routes: [
      GoRoute(
        path: AppRoutes.playMediaLink,
        builder: (_, _) => const PlayMediaLinkScreen(),
      ),
      for (final path in [AppRoutes.externalAudio, AppRoutes.externalVideo])
        GoRoute(
          path: path,
          builder: (_, state) => Scaffold(
            body: Text('$path: ${state.uri.queryParameters['uri']}'),
          ),
        ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(412, 892),
      builder: (_, _) => MaterialApp.router(
        routerConfig: router,
        theme: AppThemes.light,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    ),
  );
  await tester.pumpAndSettle();
}
