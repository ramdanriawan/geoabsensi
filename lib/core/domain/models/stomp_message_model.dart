import 'dart:convert';
import 'dart:typed_data';

import 'package:geoabsensi/core/domain/entities/stomp_message_entity.dart';

class StompMessageModel extends StompMessageEntity {
  StompMessageModel.fromJson(Map<String, dynamic> json) {
    id = int.tryParse(json['id'].toString())!;
    fromUserId = int.tryParse(json['fromUserId'].toString())!;
    toUserId = int.tryParse(json['toUserId'].toString())!;
    from = json['from']!;
    to = json['to']!;
    message = json['message']!;
    type = json['type']!;
    fileChat = json['fileChat']!;
    filesToSend = json['filesToSend'] != null
        ? ((json['filesToSend'] as List).map((e) => base64Decode(e))).toList()
        : null;

    filesToSendPath = json['filesToSendPath'] != null
        ? ((json['filesToSendPath'] as List).map((e) => e.toString())).toList()
        : null;

    createdAt = DateTime.parse(json['createdAt']);
  }

  StompMessageModel.copyOnlyFromUserIdAndToUserId(Map<String, dynamic> json) {
    id = 0;
    fromUserId = int.tryParse(json['fromUserId'].toString())!;
    toUserId = int.tryParse(json['toUserId'].toString())!;
    from = "";
    to = "";
    message = "";
    type = "";
    fileChat = "";
    filesToSend = <Uint8List>[];

    filesToSendPath = <String>[];

    createdAt = DateTime(DateTime.now().year);
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};

    data['id'] = id.toString();
    data['fromUserId'] = fromUserId.toString();
    data['toUserId'] = toUserId.toString();
    data['from'] = from;
    data['to'] = to;
    data['message'] = message;
    data['type'] = type;
    data['fileChat'] = fileChat.toString();

    if (filesToSend != null) {
      data['filesToSend'] = filesToSend!.map((e) => base64Encode(e)).toList();
      data['filesToSendPath'] = filesToSendPath;
    }

    data['createdAt'] = createdAt.toString().replaceAll(RegExp(r"\s"), "T");

    return data;
  }
}
