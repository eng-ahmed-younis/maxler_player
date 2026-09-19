import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:maxler_player/core/constants/storage_keys.dart';
import 'storage_service.dart';

@LazySingleton(as: StorageService)
class LocalStorageService implements StorageService {
  final SharedPreferencesAsync _prefs;

  LocalStorageService(this._prefs);

  @override
  Future<void> setHasCompletedOnboarding(bool value) async {
    await _prefs.setBool(LocalStorageKeys.hasCompletedOnboardingKey, value);
  }

  @override
  Future<bool> getHasCompletedOnboarding() async {
    return await _prefs.getBool(LocalStorageKeys.hasCompletedOnboardingKey) ?? false;
  }

  @override
  Future<void> setThemeMode(String mode) async {
    await _prefs.setString(LocalStorageKeys.themeModeKey, mode);
  }

  @override
  Future<String> getThemeMode() async {
    return await _prefs.getString(LocalStorageKeys.themeModeKey) ?? 'system';
  }

  @override
  Future<void> setLanguageCode(String languageCode) async {
    await _prefs.setString(LocalStorageKeys.languageCodekey, languageCode);
  }

  @override
  Future<String?> getLanguageCode() async {
    return await _prefs.getString(LocalStorageKeys.languageCodekey);
  }

  @override
  Future<void> setBool(String key, bool value) async =>
      await _prefs.setBool(key, value);

  @override
  Future<bool?> getBool(String key) async => await _prefs.getBool(key);

  @override
  Future<void> setString(String key, String value) async =>
      await _prefs.setString(key, value);

  @override
  Future<String?> getString(String key) async => await _prefs.getString(key);

  @override
  Future<void> setInt(String key, int value) async =>
      await _prefs.setInt(key, value);

  @override
  Future<int?> getInt(String key) async => await _prefs.getInt(key);

  @override
  Future<void> remove(String key) async => await _prefs.remove(key);

  @override
  Future<void> clear() async => await _prefs.clear();
}
