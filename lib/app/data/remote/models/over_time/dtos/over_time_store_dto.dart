class OverTimeStoreDto {
  String? overType;
  int? overTypeId;

  OverTimeStoreDto({
    this.overType,
    this.overTypeId,
  });

  OverTimeStoreDto.fromJson(Map<String, dynamic> json) {
    overType = json['over_type'];
    overTypeId = json['over_type_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['over_type'] = overType;
    data['over_type_id'] = overTypeId;

    return data;
  }
}
