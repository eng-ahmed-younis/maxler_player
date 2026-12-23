import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maxler_player/app/app_startup_manager.dart';
import 'package:maxler_player/core/service/storage/storage_service.dart';

class FakeStorageService implements StorageService {
  bool onboardingCompleted;
  bool permissionGranted;

  FakeStorageService({this.onboardingCompleted = false, this.permissionGranted = false});

  @override
  Future<bool> getHasCompletedOnboarding() async => onboardingCompleted;

  @override
  Future<bool?> getBool(String key) async => permissionGranted;

  @override
  Future<void> clear() async {}

  @override
  Future<int?> getInt(String key) async => null;

  @override
  Future<String?> getLanguageCode() async => null;

  @override
  Future<String?> getString(String key) async => null;

  @override
  Future<String> getThemeMode() async => 'system';

  @override
  Future<void> remove(String key) async {}

  @override
  Future<void> setBool(String key, bool value) async {}

  @override
  Future<void> setHasCompletedOnboarding(bool value) async {}

  @override
  Future<void> setInt(String key, int value) async {}

  @override
  Future<void> setLanguageCode(String languageCode) async {}

  @override
  Future<void> setString(String key, String value) async {}

  @override
  Future<void> setThemeMode(String mode) async {}
}

void main() {
  test('AppStartupManager routes to onboarding when not completed', () async {
    final storage = FakeStorageService(onboardingCompleted: false);
    final manager = AppStartupManager(storage);
    expect(await manager.determineInitialRoute(), '/onboarding');
  });

  test('AppStartupManager routes to permissions when onboarded but permissions not granted', () async {
    final storage = FakeStorageService(onboardingCompleted: true, permissionGranted: false);
    final manager = AppStartupManager(storage);
    expect(await manager.determineInitialRoute(), '/permissions');
  });

  test('AppStartupManager routes to home when onboarded and permissions granted', () async {
    final storage = FakeStorageService(onboardingCompleted: true, permissionGranted: true);
    final manager = AppStartupManager(storage);
    expect(await manager.determineInitialRoute(), '/home');
  });

  testWidgets('Verify asset audio loading', (tester) async {
    final data = await tester.runAsync(() => rootBundle.load('assets/audio/al-anbiya_018.mp3'));
    expect(data, isNotNull);
    expect(data!.lengthInBytes, greaterThan(0));
  });
}
