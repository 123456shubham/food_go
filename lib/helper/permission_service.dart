import 'dart:io';
import 'package:permission_handler/permission_handler.dart';

enum PermissionType { storage, camera, microphone, video, pdf }

class PermissionService {
  /// Request permission based on type
  static Future<bool> request(PermissionType type) async {
    Permission permission;

    switch (type) {
      case PermissionType.storage:
        if (Platform.isIOS) {
          permission = Permission.photos;
        } else {
          permission = Permission.storage;
        }
        break;

      case PermissionType.camera:
        permission = Permission.camera;
        break;

      case PermissionType.microphone:
        permission = Permission.microphone;
        break;

      case PermissionType.video:
      // For recording video, camera + microphone are needed
        bool cameraGranted = await request(PermissionType.camera);
        bool micGranted = await request(PermissionType.microphone);
        return cameraGranted && micGranted;

      case PermissionType.pdf:
      // For PDF or file access
        if (Platform.isAndroid) {
          permission = Permission.manageExternalStorage;
        } else {
          permission = Permission.photos; // iOS uses photos folder for files
        }
        break;
    }

    PermissionStatus status = await permission.status;
    if (status.isGranted) return true;

    status = await permission.request();
    return status.isGranted;
  }

  /// Check if permission is permanently denied
  static Future<bool> isPermanentlyDenied(PermissionType type) async {
    Permission permission;

    switch (type) {
      case PermissionType.storage:
        permission = Platform.isIOS ? Permission.photos : Permission.storage;
        break;
      case PermissionType.camera:
        permission = Permission.camera;
        break;
      case PermissionType.microphone:
        permission = Permission.microphone;
        break;
      case PermissionType.video:
      // Check both camera + microphone
        bool cameraDenied = await Permission.camera.isPermanentlyDenied;
        bool micDenied = await Permission.microphone.isPermanentlyDenied;
        return cameraDenied || micDenied;
      case PermissionType.pdf:
        permission = Platform.isAndroid
            ? Permission.manageExternalStorage
            : Permission.photos;
        break;
    }

    return permission.isPermanentlyDenied;
  }

  /// Open app settings if permission is permanently denied
  static Future<void> openAppSettingsIfDenied(PermissionType type) async {
    if (await isPermanentlyDenied(type)) {
      await openAppSettings();
    }
  }
}