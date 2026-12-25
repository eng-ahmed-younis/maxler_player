import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maxler_player/core/constants/storage_keys.dart';
import 'package:maxler_player/core/l10n/app_localizations.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/permission/api/permission_manager.dart';
import 'package:maxler_player/core/service/storage/storage_service.dart';
import 'package:maxler_player/core/theme/app_theme.dart';
import 'package:maxler_player/features/home/screens/widgets/first_run/start_playing_card.dart';
import 'package:mocktail/mocktail.dart';

class _Permissions extends Mock implements PermissionManager {}

class _Storage extends Mock implements StorageService {}

void main() {
  testWidgets('empty library can open a file without asking for permission', (
    tester,
  ) async {
    final permissions = _Permissions();
    when(permissions.hasMediaPermissions).thenAnswer((_) async => false);
    serviceLocator.registerSingleton<PermissionManager>(permissions);
    addTearDown(() => serviceLocator.unregister<PermissionManager>());
    var opened = 0;

    await _render(tester, onOpenFile: () => opened++, onRescan: () {});
    expect(find.text('Allow Media Access'), findsOneWidget);
    expect(find.text('Rescan Storage'), findsNothing);
    await tester.tap(find.text('Open a file'));
    expect(opened, 1);
    verifyNever(permissions.requestMediaPermissions);
  });

  testWidgets('granting library access persists it and refreshes the scan', (
    tester,
  ) async {
    final permissions = _Permissions();
    final storage = _Storage();
    when(permissions.hasMediaPermissions).thenAnswer((_) async => false);
    when(permissions.requestMediaPermissions).thenAnswer((_) async => true);
    when(() => storage.setBool(LocalStorageKeys.permissionsKey, true))
        .thenAnswer((_) async {});
    serviceLocator.registerSingleton<PermissionManager>(permissions);
    serviceLocator.registerSingleton<StorageService>(storage);
    addTearDown(() => serviceLocator.unregister<PermissionManager>());
    addTearDown(() => serviceLocator.unregister<StorageService>());
    var scans = 0;

    await _render(tester, onOpenFile: () {}, onRescan: () => scans++);
    await tester.tap(find.text('Allow Media Access'));
    await tester.pumpAndSettle();

    expect(find.text('Rescan Storage'), findsOneWidget);
    expect(scans, 1);
    verify(() => storage.setBool(LocalStorageKeys.permissionsKey, true))
        .called(1);
  });
}

Future<void> _render(
  WidgetTester tester, {
  required VoidCallback onOpenFile,
  required VoidCallback onRescan,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: AppThemes.light,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: StartPlayingCard(
          scanFailed: false,
          onOpenFile: onOpenFile,
          onRescan: onRescan,
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}
