
class AttendanceStoreDto {
  String? checkInTime;
  String? date;
  double? lat;
  double? lng;

  AttendanceStoreDto(
      {
      this.checkInTime,
      this.date,
      this.lat,
      this.lng,
      });

  AttendanceStoreDto.fromJson(Map<String, dynamic> json) {
    checkInTime = json['check_in_time'];
    date = json['date'];
    lat = json['lat'];
    lng = json['lng'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['check_in_time'] = checkInTime;
    data['date'] = date;
    data['lat'] = lat;
    data['lng'] = lng;

    return data;
  }
}