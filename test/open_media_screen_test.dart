import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/l10n/app_localizations.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/service/navigation/external_media_channel.dart';
import 'package:maxler_player/core/theme/app_theme.dart';
import 'package:maxler_player/features/more/open_media_screen.dart';

void main() {
  for (final (mime, route) in [
    ('audio/mpeg', AppRoutes.externalAudio),
    ('video/mp4', AppRoutes.externalVideo),
  ]) {
    testWidgets('routes a picked $mime file by its MIME type', (tester) async {
      const uri = 'content://com.example.documents/document/123';
      await _openScreen(tester, (call) {
        return {'uri': uri, 'name': 'Media sample', 'providerType': mime};
      });

      await tester.runAsync(() => tester.tap(find.text('Browse files')));
      await tester.pumpAndSettle();

      expect(find.text('$route: Media sample $uri'), findsOneWidget);
    });
  }

  testWidgets('cancellation leaves the file opener ready to retry', (
    tester,
  ) async {
    await _openScreen(tester, (_) => null);
    await tester.runAsync(() => tester.tap(find.text('Browse files')));
    await tester.pumpAndSettle();

    expect(
      tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
      isNotNull,
    );
    expect(find.text('Choose a supported audio or video file.'), findsNothing);
  });

  testWidgets('unsupported files are rejected on the file opener', (
    tester,
  ) async {
    await _openScreen(tester, (_) {
      return {'uri': 'file:///documents/report.pdf', 'name': 'report.pdf'};
    });
    await tester.runAsync(() => tester.tap(find.text('Browse files')));
    await tester.pumpAndSettle();

    expect(
      find.text('Choose a supported audio or video file.'),
      findsOneWidget,
    );
    expect(find.text('Browse files'), findsOneWidget);
  });
}

Future<void> _openScreen(
  WidgetTester tester,
  Object? Function(MethodCall call) response,
) async {
  final contract = (await tester.runAsync(ExternalMediaChannel.load))!;
  final channel = MethodChannel(contract.name);
  final messenger = tester.binding.defaultBinaryMessenger;
  messenger.setMockMethodCallHandler(channel, (call) async {
    expect(call.method, contract.pickLocalMedia);
    return response(call);
  });
  addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
  final router = GoRouter(
    initialLocation: AppRoutes.openLocalMedia,
    routes: [
      GoRoute(
        path: AppRoutes.openLocalMedia,
        builder: (_, _) => const OpenMediaScreen(),
      ),
      for (final route in [AppRoutes.externalAudio, AppRoutes.externalVideo])
        GoRoute(
          path: route,
          builder: (_, state) => Scaffold(
            body: Text(
              '$route: ${state.uri.queryParameters['name']} '
              '${state.uri.queryParameters['uri']}',
            ),
          ),
        ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(412, 892),
      builder: (_, _) => MaterialApp.router(
        theme: AppThemes.light,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    ),
  );
  await tester.pumpAndSettle();
}
