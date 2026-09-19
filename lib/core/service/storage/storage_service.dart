abstract class StorageService {
  Future<void> setHasCompletedOnboarding(bool value);
  Future<bool> getHasCompletedOnboarding();

  Future<void> setThemeMode(String mode);
  Future<String> getThemeMode();

  Future<void> setLanguageCode(String languageCode);
  Future<String?> getLanguageCode();

  Future<void> setBool(String key, bool value);
  Future<bool?> getBool(String key);

  Future<void> setString(String key, String value);
  Future<String?> getString(String key);

  Future<void> setInt(String key, int value);
  Future<int?> getInt(String key);

  Future<void> remove(String key);
  Future<void> clear();
}
