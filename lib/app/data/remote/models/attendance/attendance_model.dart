import 'package:geoabsensi/core/helpers/util.dart';

class Attendance {
  int? id;
  int? userId;
  String? checkInTime;
  String? checkOutTime;
  double? attendanceTotalHours;
  String? date;
  String? status;
  String? picture;
  String? pictureCheckOut;
  String? lat;
  String? lng;
  double? distanceInMeters;
  double? distanceInMetersCheckOut;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  bool? isPresent;
  bool? isLate;
  bool? isNotPresent;
  bool? isWfh;
  bool? isCheckOut;
  bool? isCheckIn;
  bool? isCanAttendance;
  bool? isCanCheckOut;
  bool? canBreakTime;
  bool? canOverTime;
  bool? canOffDay;
  bool? canLeave;
  bool? canTrip;
  bool? canNote;

  Attendance(
      {this.id,
      this.userId,
      this.checkInTime,
      this.checkOutTime,
      this.attendanceTotalHours,
      this.date,
      this.status,
      this.picture,
      this.pictureCheckOut,
      this.lat,
      this.lng,
      this.distanceInMeters,
      this.distanceInMetersCheckOut,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.isPresent,
      this.isLate,
      this.isNotPresent,
      this.isWfh,
      this.isCheckOut,
      this.isCheckIn,
      this.isCanAttendance,
      this.isCanCheckOut,
      this.canBreakTime,
      this.canOverTime,
      this.canOffDay,
      this.canLeave,
      this.canTrip,
      this.canNote});

  Attendance.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    checkInTime = json['check_in_time'];
    checkOutTime = json['check_out_time'];
    attendanceTotalHours = util.tryParseToDouble(json['attendance_total_hours']);
    date = json['date'];
    status = json['status'];
    picture = json['picture'];
    pictureCheckOut = json['picture_check_out'];
    lat = json['lat'];
    lng = json['lng'];
    distanceInMeters = util.tryParseToDouble( json['distance_in_meters']);
    distanceInMetersCheckOut = util.tryParseToDouble(json['distance_in_meters_check_out']);
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    isPresent = json['isPresent'];
    isLate = json['isLate'];
    isNotPresent = json['isNotPresent'];
    isWfh = json['isWfh'];
    isCheckOut = json['isCheckOut'];
    isCheckIn = json['isCheckIn'];
    isCanAttendance = json['isCanAttendance'];
    isCanCheckOut = json['isCanCheckOut'];
    canBreakTime = json['canBreakTime'];
    canOverTime = json['canOverTime'];
    canOffDay = json['canOffDay'];
    canLeave = json['canLeave'];
    canTrip = json['canTrip'];
    canNote = json['canNote'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['check_in_time'] = checkInTime;
    data['check_out_time'] = checkOutTime;
    data['attendance_total_hours'] = attendanceTotalHours;
    data['date'] = date;
    data['status'] = status;
    data['picture'] = picture;
    data['picture_check_out'] = pictureCheckOut;
    data['lat'] = lat;
    data['lng'] = lng;
    data['distance_in_meters'] = distanceInMeters;
    data['distance_in_meters_check_out'] = distanceInMetersCheckOut;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    data['isPresent'] = isPresent;
    data['isLate'] = isLate;
    data['isNotPresent'] = isNotPresent;
    data['isWfh'] = isWfh;
    data['isCheckOut'] = isCheckOut;
    data['isCheckIn'] = isCheckIn;
    data['isCanAttendance'] = isCanAttendance;
    data['isCanCheckOut'] = isCanCheckOut;
    data['canBreakTime'] = canBreakTime;
    data['canOverTime'] = canOverTime;
    data['canOffDay'] = canOffDay;
    data['canLeave'] = canLeave;
    data['canTrip'] = canTrip;
    data['canNote'] = canNote;
    return data;
  }
}