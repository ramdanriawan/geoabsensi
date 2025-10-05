class OffDayStoreDto {
  int? offTypeId;
  String? startDate;
  String? endDate;

  OffDayStoreDto({this.offTypeId, this.startDate, this.endDate});

  OffDayStoreDto.fromJson(Map<String, dynamic> json) {
    offTypeId = json['off_type_id'];
    startDate = json['start_date'];
    endDate = json['end_date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['off_type_id'] = offTypeId;
    data['start_date'] = startDate;
    data['end_date'] = endDate;

    return data;
  }
}