import 'package:geoabsensi/core/domain/entities/firebase_notification_entity.dart';

class FirebaseNotificationModel extends FirebaseNotificationEntity {
  FirebaseNotificationModel.fromJson(Map<String, dynamic> json) {
    id = int.parse(json['id'].toString());
    body = json['body'].toString();
    createdAt = DateTime.tryParse(json['created_at'].toString());
    payload = json['payload'].toString();
    receiverType = json['receiver_type'].toString();
    title = json['title'].toString();
    status = json['status'].toString();
    userLists = (json['userLists'] as List)
        .map((e) => int.parse(e.toString()))
        .toList();
  }
}
