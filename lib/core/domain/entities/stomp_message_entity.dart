import 'dart:typed_data';

import 'package:equatable/equatable.dart';

class StompMessageEntity extends Equatable  {
  int? id;
  int? fromUserId;
  int? toUserId;
  String? from;
  String? to;
  String? message;
  String? type;
  String? fileChat;
  List<Uint8List>? filesToSend;
  List<String>? filesToSendPath;
  DateTime? createdAt;

  StompMessageEntity({
    this.id,
    this.fromUserId,
    this.toUserId,
    this.from,
    this.to,
    this.message,
    this.filesToSend,
    this.filesToSendPath,
    this.fileChat,
    this.createdAt,
    this.type,
  });

  @override
  // TODO: implement props
  List<Object?> get props => throw UnimplementedError();
}
