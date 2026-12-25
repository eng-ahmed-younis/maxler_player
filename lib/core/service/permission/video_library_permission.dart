import 'package:photo_manager/photo_manager.dart';

const videoLibraryPermission = PermissionRequestOption(
  androidPermission: AndroidPermission(
    type: RequestType.video,
    mediaLocation: false,
  ),
);
