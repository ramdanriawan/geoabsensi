import 'package:geoabsensi/domain/entities/favorite_entity.dart';

class FavoriteModel extends FavoriteEntity {
  FavoriteModel({super.id, super.path, super.createdAt});

  FavoriteModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    path = json['path'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['path'] = path;
    data['createdAt'] = createdAt;
    return data;
  }
}
