import 'package:geoabsensi/core/domain/entities/custom_dropdown_item_entity.dart';

class CustomDropdownItemModel<T> extends CustomDropdownItemEntity<T> {
  CustomDropdownItemModel.fromJson(Map<String, dynamic> json) {
    id = int.parse(json['id'].toString());
    text = json['text'];
    isActive = json['is_active'];
    object = json['object'];

  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};

    data['id'] = id;
    data['text'] = text;
    data['is_active'] = isActive;
    data['object'] = object;

    return data;
  }

}