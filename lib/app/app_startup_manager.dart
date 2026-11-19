import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/constants/storage_keys.dart';
import 'package:maxler_player/core/service/storage/storage_service.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';

@lazySingleton
class AppStartupManager {
  final StorageService _storageService;

  AppStartupManager(this._storageService);

  /// Determines the initial route based on onboarding completion and permission status.
  Future<String> determineInitialRoute() async {
    final isCompleted = await _storageService.getHasCompletedOnboarding();
    if (!isCompleted) {
      return AppRoutes.onboarding;
    }

    final isGranted = await _storageService.getBool(LocalStorageKeys.permissionsKey) ?? false;
    if (!isGranted) {
      return AppRoutes.permissions;
    }

    return AppRoutes.home;
  }
}
