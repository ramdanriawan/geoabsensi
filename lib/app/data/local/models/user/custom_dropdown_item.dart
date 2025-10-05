class CustomDropdownItem<T> {
  num? id;
  String? text;
  bool isActive = false;
  T? object;

  CustomDropdownItem({
    this.id,
    this.text,
    this.isActive = false,
    this.object,
  });

  CustomDropdownItem.fromJson(Map<String, dynamic> json) {
    id = num.parse(json['id'].toString());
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
