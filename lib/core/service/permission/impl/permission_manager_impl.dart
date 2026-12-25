import 'dart:io';

import 'package:injectable/injectable.dart';
import 'package:permission_handler/permission_handler.dart' as ph;
import 'package:photo_manager/photo_manager.dart';

import '../api/permission_manager.dart';
import '../video_library_permission.dart';

@LazySingleton(as: PermissionManager)
class PermissionManagerImpl implements PermissionManager {
  @override
  Future<bool> requestMediaPermissions() async {
    if (!Platform.isAndroid && !Platform.isIOS) return true;
    final audio = Platform.isAndroid
        ? await ph.Permission.audio.request()
        : await ph.Permission.mediaLibrary.request();
    final video = await PhotoManager.requestPermissionExtend(
      requestOption: videoLibraryPermission,
    );
    return audio.isGranted || video.hasAccess;
  }

  @override
  Future<bool> hasMediaPermissions() async {
    if (!Platform.isAndroid && !Platform.isIOS) return true;
    final audio = Platform.isAndroid
        ? await ph.Permission.audio.isGranted ||
              await ph.Permission.storage.isGranted
        : await ph.Permission.mediaLibrary.isGranted;
    if (audio) return true;
    final video = await PhotoManager.getPermissionState(
      requestOption: videoLibraryPermission,
    );
    return video.hasAccess;
  }

  @override
  Future<bool> openAppSettings() => ph.openAppSettings();
}
