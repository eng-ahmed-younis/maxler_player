abstract class PermissionManager {
  Future<bool> requestMediaPermissions();
  Future<bool> hasMediaPermissions();
  Future<bool> openAppSettings();
}
