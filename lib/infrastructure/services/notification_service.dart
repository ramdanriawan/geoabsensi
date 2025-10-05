import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:geoabsensi/app/data/remote/models/user/user_model.dart';
import 'package:geoabsensi/core/domain/models/firebase_notification.dart';
import 'package:geoabsensi/core/helpers/util.dart';
import 'package:geoabsensi/infrastructure/services/user_service.dart';
import 'package:get/get.dart';

class NotificationService extends GetxService {
  final String _collection = "notifications";
  final String _document = "WLSlkA7WutwAeOLhIsGv";

  static FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static InitializationSettings initializationSettings =
      const InitializationSettings(
    android: AndroidInitializationSettings('mipmap/ic_launcher'),
    iOS: DarwinInitializationSettings(),
  );

  static Future<void> onUserLogoutCallback() async {
    await flutterLocalNotificationsPlugin.cancelAll();
  }

  void showNotification({String? payload, String? title, String? body}) async {
    flutterLocalNotificationsPlugin.initialize(initializationSettings,
        onDidReceiveNotificationResponse: (notificationResponse) {},
        onDidReceiveBackgroundNotificationResponse: null);

    AndroidNotificationDetails androidNotificationDetails =
        AndroidNotificationDetails('channelId', 'channelName',
            channelDescription: 'channelDescription',
            importance: Importance.max,
            priority: Priority.high,
            sound: RawResourceAndroidNotificationSound("notification"),
            styleInformation: payload.toString().isURL
                ? BigPictureStyleInformation(FilePathAndroidBitmap(
                    (await util.downloadFile(payload!)).path))
                : null,
            ticker: 'ticker');

    const DarwinNotificationDetails darwinNotificationDetails =
        DarwinNotificationDetails(
      threadIdentifier: 'channelDescription',
      subtitle: "title",
      categoryIdentifier: "category",
    );

    NotificationDetails notificationDetails = NotificationDetails(
        android: androidNotificationDetails, iOS: darwinNotificationDetails);

    await flutterLocalNotificationsPlugin.show(
        DateTime.now().millisecond, title, body, notificationDetails,
        payload: payload);
  }

  void listenNotificationFromFirebase() async {
    // pastikan usernya ada dulu

    try {
      final database = FirebaseFirestore.instance.collection(_collection);
      User? user;
      UserService.listenUser(callback: (newUserUpdate) {
        user = newUserUpdate!;
      });

      database.doc(_document).snapshots().listen((event) async {
        var data = event.data();

        if (data != null) {
          FirebaseNotification firebaseNotification =
              FirebaseNotification.fromJson(data);

          if (firebaseNotification.status?.toLowerCase() == "new") {
            // filter notifikasinya sesuai pengaturan settingan si user

            // cek tujuannya ke siapa, kalau gak sama maka jangan munculin notifikasinya
            if (firebaseNotification.receiverType?.toLowerCase() ==
                    'admin' ||
                firebaseNotification.receiverType?.toLowerCase() ==
                    'employee') {
              if(firebaseNotification.receiverType?.toLowerCase() != user?.level) {
                return;
              }
            }

            bool checkIfUserExists =
                firebaseNotification.userLists.firstWhereOrNull((element) {
                      return element == user?.id;
                    }) !=
                    null;

            if (checkIfUserExists &&
                firebaseNotification.receiverType?.toLowerCase() == "user" &&
                user?.isUserLogin == true) {
              // kalau bukan devicenya maka gak usah kirim notif
              var display =
                  (await DeviceInfoPlugin().deviceInfo).data['display'];

              if (display != user?.display) {
                return;
              }

              showNotification(
                  title: firebaseNotification.title!,
                  body: firebaseNotification.body!,
                  payload: firebaseNotification.payload!);
            } else if (firebaseNotification.receiverType?.toLowerCase() ==
                "all") {
              showNotification(
                  title: firebaseNotification.title!,
                  body: firebaseNotification.body!,
                  payload: firebaseNotification.payload!);
            }
          }
        }
      });
    } on Exception {}
  }
}
