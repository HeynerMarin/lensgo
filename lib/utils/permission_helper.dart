import 'package:permission_handler/permission_handler.dart';
import 'dart:io' show Platform;

class PermissionHelper {
  static Future<bool> requestCameraPermission() async {
    final status = await Permission.camera.request();
    return status.isGranted;
  }

  static Future<bool> requestGalleryPermission() async {
    if (await Permission.photos.isGranted) return true;

    if (Platform.isAndroid) {
      final sdkInt = int.tryParse(Platform.version);
      if (sdkInt != null && sdkInt >= 33) {
        final status = await Permission.photos.request();
        return status.isGranted;
      } else {
        final status = await Permission.storage.request();
        return status.isGranted;
      }
    }

    final status = await Permission.photos.request();
    return status.isGranted;
  }

  static Future<bool> requestAllPermissions() async {
    final camera = await requestCameraPermission();
    final gallery = await requestGalleryPermission();
    return camera && gallery;
  }
}