import 'dart:io';
import 'package:injectable/injectable.dart';
import 'package:on_audio_query/on_audio_query.dart';
import 'package:permission_handler/permission_handler.dart' as ph;
import '../api/permission_manager.dart';

@LazySingleton(as: PermissionManager)
class PermissionManagerImpl implements PermissionManager {
  final OnAudioQuery _audioQuery = OnAudioQuery();

  @override
  Future<bool> requestMediaPermissions() async {
    if (Platform.isAndroid) {
      try {
        bool hasPermission = await _audioQuery.permissionsStatus();
        if (!hasPermission) {
          hasPermission = await _audioQuery.permissionsRequest();
        }
        return hasPermission;
      } catch (_) {
        Map<ph.Permission, ph.PermissionStatus> statuses = await [
          ph.Permission.audio,
          ph.Permission.videos,
        ].request();

        bool isAudioGranted = statuses[ph.Permission.audio]?.isGranted ?? false;
        bool isVideoGranted = statuses[ph.Permission.videos]?.isGranted ?? false;

        if (isAudioGranted || isVideoGranted) {
          return true;
        }

        ph.PermissionStatus storageStatus = await ph.Permission.storage.request();
        return storageStatus.isGranted;
      }
    } else if (Platform.isIOS) {
      Map<ph.Permission, ph.PermissionStatus> statuses = await [
        ph.Permission.photos,
        ph.Permission.mediaLibrary,
      ].request();

      bool isPhotosGranted = statuses[ph.Permission.photos]?.isGranted ?? false;
      bool isMediaGranted = statuses[ph.Permission.mediaLibrary]?.isGranted ?? false;

      return isPhotosGranted || isMediaGranted;
    }

    return true;
  }

  @override
  Future<bool> hasMediaPermissions() async {
    if (Platform.isAndroid) {
      try {
        return await _audioQuery.permissionsStatus();
      } catch (_) {
        bool audio = await ph.Permission.audio.isGranted;
        bool video = await ph.Permission.videos.isGranted;
        bool storage = await ph.Permission.storage.isGranted;

        return audio || video || storage;
      }
    } else if (Platform.isIOS) {
      bool photos = await ph.Permission.photos.isGranted;
      bool media = await ph.Permission.mediaLibrary.isGranted;

      return photos || media;
    }
    return true;
  }

  @override
  Future<bool> openAppSettings() async {
    return await ph.openAppSettings();
  }
}
