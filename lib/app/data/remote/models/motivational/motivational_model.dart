import 'package:copy_with_extension/copy_with_extension.dart';


part 'motivational_model.g.dart';

@CopyWith()
class Motivational {
  int? id;
  String? word;
  String? createdAt;
  String? updatedAt;

  Motivational({this.id, this.word, this.createdAt, this.updatedAt});

  Motivational.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    word = json['word'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['id'] = id;
    data['word'] = word;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;

    return data;
  }
}
