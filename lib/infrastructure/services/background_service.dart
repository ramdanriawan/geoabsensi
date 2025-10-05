import 'dart:async';

import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:geoabsensi/infrastructure/services/firebase_service.dart';
import 'package:geoabsensi/infrastructure/services/notification_service.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

@pragma('vm:entry-point')
class BackgroundService extends GetxService {
  static FlutterBackgroundService flutterBackgroundService =
      FlutterBackgroundService();

  @pragma('vm:entry-point')
  static Future<void> onAppStart(serviceInstance) async {
    GetStorage.init().then((value) {

      FirebaseService.initializeFirebaseApp().then((value) {
        NotificationService().listenNotificationFromFirebase();
      });
    });
  }

  static void configureFlutterBackgroundService(
      String initialNotificationContent, String initialNotificationTitle) {
    BackgroundService.flutterBackgroundService
        .configure(
            androidConfiguration: AndroidConfiguration(
              onStart: BackgroundService.onAppStart,
              autoStart: true,
              isForegroundMode: true,
              autoStartOnBoot: true,
              foregroundServiceNotificationId:
                  DateTime.now().millisecondsSinceEpoch,
              initialNotificationContent: initialNotificationContent,
              initialNotificationTitle: initialNotificationTitle,
            ),
            iosConfiguration: IosConfiguration(
              onForeground: (serviceInstance) {},
              autoStart: true,
            ))
        .then((value) {
      return null;
    });

    BackgroundService.flutterBackgroundService.startService();
  }
}
