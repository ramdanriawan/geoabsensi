class TripStoreDto {
  int? tripTypeId;
  String? startDate;
  String? endDate;
  double? lat;
  double? lng;

  TripStoreDto({
    this.tripTypeId,
    this.startDate,
    this.endDate,
    this.lat,
    this.lng
  });

  TripStoreDto.fromJson(Map<String, dynamic> json) {
    tripTypeId = json['trip_type_id'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    lat = json['lat'];
    lng = json['lng'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['trip_type_id'] = tripTypeId;
    data['start_date'] = startDate;
    data['end_date'] = endDate;
    data['lat'] = lat;
    data['lng'] = lng;

    return data;
  }
}
