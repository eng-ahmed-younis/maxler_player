import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/constants/storage_keys.dart';
import 'package:maxler_player/core/service/storage/storage_service.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';

@lazySingleton
class AppStartupManager {
  final StorageService _storageService;

  AppStartupManager(this._storageService);

  /// Determines the initial route based on onboarding completion and permission status in parallel.
  Future<String> determineInitialRoute() async {
    // Fetch both keys concurrently to minimize startup latency
    final results = await Future.wait<dynamic>([
      _storageService.getHasCompletedOnboarding(),
      _storageService.getBool(LocalStorageKeys.permissionsKey),
    ]);

    final isCompleted = (results[0] as bool?) ?? false;
    final isGranted = (results[1] as bool?) ?? false;

    if (!isCompleted) {
      return AppRoutes.onboarding;
    }

    if (!isGranted) {
      return AppRoutes.permissions;
    }

    return AppRoutes.home;
  }
}
