import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/service/navigation/external_media_bridge.dart';
import 'package:maxler_player/core/service/navigation/external_media_channel.dart';
import 'package:maxler_player/core/service/navigation/external_media.dart';

void main() {
  testWidgets('Cold audio replaces Splash and warm video preserves Home', (
    tester,
  ) async {
    final contract = (await tester.runAsync(ExternalMediaChannel.load))!;
    final channel = MethodChannel(contract.name);
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    Map<String, Object?>? pending = {
      'uri': 'content://media/external/audio/media/123',
      'type': 'audio/mpeg',
    };
    final firstReadStarted = Completer<void>();
    final finishFirstRead = Completer<void>();
    final calledMethods = <String>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      calledMethods.add(call.method);
      final payload = pending;
      pending = null;
      if (!firstReadStarted.isCompleted) {
        firstReadStarted.complete();
        await finishFirstRead.future;
      }
      return payload;
    });
    Future<void> notifyMediaOpened() => messenger.handlePlatformMessage(
      channel.name,
      const StandardMethodCodec().encodeMethodCall(
        MethodCall(contract.onMediaOpened),
      ),
      (_) {},
    );
    final router = GoRouter(
      initialLocation: AppRoutes.splash,
      overridePlatformDefaultLocation: true,
      routes: [
        for (final path in [
          AppRoutes.splash,
          AppRoutes.home,
          AppRoutes.externalAudio,
          AppRoutes.externalVideo,
        ])
          GoRoute(path: path, builder: (_, state) => Text(state.uri.path)),
      ],
    );
    final bridge = ExternalMediaBridge(router, contract);
    addTearDown(() {
      bridge.dispose();
      router.dispose();
      messenger.setMockMethodCallHandler(channel, null);
    });
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();
    bridge.start();
    await firstReadStarted.future;
    // Android can signal while Flutter is already taking the startup intent.
    await notifyMediaOpened();
    finishFirstRead.complete();
    await tester.pumpAndSettle();
    expect(router.routerDelegate.currentConfiguration.error, isNull);
    expect(router.state.uri.path, AppRoutes.externalAudio);
    expect(
      router.state.uri.queryParameters['uri'],
      'content://media/external/audio/media/123',
    );
    expect(router.canPop(), isFalse);

    router.go(AppRoutes.home);
    await tester.pumpAndSettle();
    pending = {
      'uri': 'content://media/external/video/media/456',
      'type': 'video/mp4',
    };
    await notifyMediaOpened();
    await tester.pumpAndSettle();
    expect(router.canPop(), isTrue);
    expect(find.text(AppRoutes.externalVideo), findsOneWidget);
    router.pop();
    await tester.pumpAndSettle();
    expect(find.text(AppRoutes.home), findsOneWidget);
    expect(calledMethods, List.filled(3, contract.getInitialMedia));
  });

  test('An Android audio intent preserves the full content URI', () {
    const source = 'content://media/external/audio/media/123';
    final request = ExternalMedia.fromIntent(
      source: source,
      mimeType: 'audio/*',
      name: 'Track 50%.opus',
      size: 42,
    )!;
    final route = Uri.parse(request.location(1));
    final restored = ExternalMedia.fromRoute(route, request.type)!;
    expect(route.path, AppRoutes.externalAudio);
    expect(restored.source, source);
    expect(restored.titleOr('Audio'), 'Track 50%.opus');
    expect(restored.size, 42);
  });

  test(
    'A document provider MIME type identifies video without an extension',
    () {
      const source = 'content://example.test/document/encoded%2Fid?token=a%2Bb';
      final request = ExternalMedia.fromIntent(
        source: source,
        mimeType: 'application/octet-stream',
        providerType: 'video/mp4',
      )!;
      expect(request.type, ExternalMediaType.video);
      final route = Uri.parse(request.location(2));
      expect(route.path, AppRoutes.externalVideo);
      expect(route.queryParameters['uri'], source);
    },
  );

  test('A custom deep link preserves the complete stream URL', () {
    const source = 'https://example.test/stream?token=a%2Bb&part=1';
    final link = Uri(
      scheme: 'maxler',
      host: 'open',
      path: '/audio',
      queryParameters: {'uri': source},
    );
    final request = ExternalMedia.fromIntent(source: link.toString())!;
    expect(request.source, source);
    expect(request.type, ExternalMediaType.audio);
  });

  test('Unknown links and unsupported stream schemes are rejected', () {
    expect(
      ExternalMedia.fromIntent(source: '/external/audio/media/123'),
      isNull,
    );
    expect(
      ExternalMedia.fromIntent(
        source: 'content://example.test/documents/123',
        providerType: 'application/pdf',
      )?.type,
      ExternalMediaType.unknown,
    );
    expect(
      ExternalMedia.fromIntent(
        source: 'maxler://open/audio?uri=file%3A%2F%2F%2Fprivate.mp3',
      ),
      isNull,
    );
  });

  test('An iOS document file URL keeps its encoded filename and MIME type', () {
    const source = 'file:///private/tmp/Video%20%2550.mov';
    final media = ExternalMedia.fromIntent(
      source: source,
      providerType: 'video/quicktime',
      name: 'Video %50.mov',
    )!;
    expect(media.type, ExternalMediaType.video);
    expect(media.uri.scheme, 'file');
    expect(media.source, source);
    expect(media.mimeType, 'video/quicktime');
    expect(media.titleOr('Video'), 'Video %50.mov');
  });
}

