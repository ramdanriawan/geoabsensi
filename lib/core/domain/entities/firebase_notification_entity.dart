import 'package:equatable/equatable.dart';

class FirebaseNotificationEntity extends Equatable  {
  int? id;
  String? body;
  DateTime? createdAt;
  String? payload;
  String? receiverType;
  String? title;
  String? status;
  String? subject;
  List<int> userLists;

  FirebaseNotificationEntity(
      {this.id,
      this.body,
      this.createdAt,
      this.payload,
      this.receiverType,
      this.title,
      this.status,
      this.subject,
      this.userLists = const []});

  @override
  // TODO: implement props
  List<Object?> get props => [id];
}
