import 'dart:async';

import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/service/navigation/external_media.dart';
import 'package:maxler_player/core/service/navigation/external_media_channel.dart';

class ExternalMediaBridge {
  ExternalMediaBridge(this._router, this._contract)
    : _channel = MethodChannel(_contract.name);

  final ExternalMediaChannel _contract;
  final MethodChannel _channel;
  final GoRouter _router;
  bool _draining = false;
  bool _pending = false;
  bool _disposed = false;
  int _requestId = 0;

  void start() {
    // register listener to enable flutter receive method from kotlin
    _channel.setMethodCallHandler((call) async {
      // if app is already opened user receive media intent and send notification to flutter to pull updated
      if (call.method == _contract.onMediaOpened) unawaited(_drain());
    });
    // Handle cold-start scenarios where the native platform receives
    // a media intent before Flutter registers its method call handler.
    // when user open media when app is totally closed,
    // the native platform will send the intent to flutter when flutter is ready to receive it.
    // Request any pending media without waiting for a native notification.
    unawaited(_drain());
  }

  void dispose() {
    _disposed = true;
    _channel.setMethodCallHandler(null);
  }

  Future<void> _drain() async {
    _pending = true;
    if (_draining) return;
    _draining = true;
    try {
      Map<String, Object?>? latest;
      while (_pending && !_disposed) {
        _pending = false;
        final payload = await _channel
            .invokeMapMethod<String, Object?>(_contract.getInitialMedia)
            .onError<PlatformException>((error, stack) {
              if (_pending || _disposed) return null;
              Error.throwWithStackTrace(error, stack);
            });
        // A notification for the file already being read may trigger a
        // second read. Keep the previous payload if that read is empty.
        latest = payload ?? latest;
      }
      if (latest == null || _disposed) return;
      final source = latest['uri'] as String?;
      if (source == null) return;
      final request = ExternalMedia.fromIntent(
        source: source,
        mimeType: latest['type'] as String?,
        providerType: latest['providerType'] as String?,
        name: latest['name'] as String?,
        size: latest['size'] as int?,
      );
      if (request == null || request.type == ExternalMediaType.unknown) {
        _open(AppRoutes.externalMediaError);
      } else {
        _open(request.location(++_requestId));
      }
    } on MissingPluginException {
      // The native channel may be absent in host-side tests.
    } on PlatformException {
      if (!_disposed) _open(AppRoutes.externalMediaError);
    } finally {
      _draining = false;
    }
  }

  void _open(String location) {
    final current = _router.routerDelegate.currentConfiguration.matches.isEmpty
        ? AppRoutes.splash
        : _router.state.uri.path;
    if (current == AppRoutes.splash) {
      // Remove Splash so its startup callback cannot override this route.
      _router.go(location);
    } else if (current == AppRoutes.externalAudio ||
        current == AppRoutes.externalVideo ||
        current == AppRoutes.externalMediaError) {
      unawaited(_router.pushReplacement<void>(location));
    } else {
      unawaited(_router.push<void>(location));
    }
  }
}
