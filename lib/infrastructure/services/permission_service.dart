import 'dart:async';

import 'package:app_settings/app_settings.dart';
import 'package:geoabsensi/core/helpers/util.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

import 'background_service.dart';

class PermissionService extends GetxService {
  Future<PermissionStatus> getManageExternalStoragePermission() async {
    await Permission.manageExternalStorage.request();

    var permission = await Permission.manageExternalStorage.status;
    if (permission != PermissionStatus.granted) {
      await Permission.manageExternalStorage.request();
    }
    return permission;
  }

  Future<PermissionStatus> getNotificationPermission({
    String initialNotificationContent = "",
    String initialNotificationTitle = "",
  }) async {
    var permission = await Permission.notification.status;
    if (permission != PermissionStatus.granted) {
      permission = await Permission.notification.request();
      if (permission.isGranted) {
        BackgroundService.configureFlutterBackgroundService(
            initialNotificationContent, initialNotificationTitle);
      } else {
        util.showDialogOkCancel(
            Get.context!, "information".tr, "${"allow_notification".tr}?",
            () async {
          await AppSettings.openAppSettings(type: AppSettingsType.notification);

          Get.close(1);

          var permission = await Permission.notification.status;

          if (permission.isGranted) {
            BackgroundService.configureFlutterBackgroundService(
                initialNotificationContent, initialNotificationTitle);
          }
        });
      }
    }

    return permission;
  }
}
