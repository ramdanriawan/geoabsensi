import 'package:geoabsensi/core/helpers/util.dart';

class Visit {
  int? id;
  int? userId;
  int? visitTypeId;
  String? checkInTime;
  String? date;
  String? status;
  String? picture;
  String? lat;
  String? lng;
  double? distanceInKilometers;
  String? createdAt;
  String? updatedAt;
  Null? deletedAt;
  String? pictureUrl;
  CheckInTimeDateTime? checkInTimeDateTime;
  CheckInTimeDateTime? dateDateTime;
  bool? isTooFaster;
  bool? isPresent;
  bool? isCheckIn;
  bool? isCanDelete;
  bool? isCanEdit;
  bool? isCanShow;
  String? createdAtHuman;
  String? updatedAtHuman;
  String? deletedAtHuman;
  CheckInTimeDateTime? createdAtDateTime;
  CheckInTimeDateTime? updatedAtDateTime;
  CheckInTimeDateTime? deletedAtDateTime;

  Visit(
      {this.id,
      this.userId,
      this.visitTypeId,
      this.checkInTime,
      this.date,
      this.status,
      this.picture,
      this.lat,
      this.lng,
      this.distanceInKilometers,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.pictureUrl,
      this.checkInTimeDateTime,
      this.dateDateTime,
      this.isTooFaster,
      this.isPresent,
      this.isCheckIn,
      this.isCanDelete,
      this.isCanEdit,
      this.isCanShow,
      this.createdAtHuman,
      this.updatedAtHuman,
      this.deletedAtHuman,
      this.createdAtDateTime,
      this.updatedAtDateTime,
      this.deletedAtDateTime});

  Visit.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    visitTypeId = json['visit_type_id'];
    checkInTime = json['check_in_time'];
    date = json['date'];
    status = json['status'];
    picture = json['picture'];
    lat = json['lat'];
    lng = json['lng'];
    distanceInKilometers = util.tryParseToDouble(json['distance_in_kilometers']);
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    pictureUrl = json['pictureUrl'];
    checkInTimeDateTime = json['checkInTimeDateTime'] != null
        ? new CheckInTimeDateTime.fromJson(json['checkInTimeDateTime'])
        : null;
    dateDateTime = json['dateDateTime'] != null
        ? new CheckInTimeDateTime.fromJson(json['dateDateTime'])
        : null;
    isTooFaster = json['isTooFaster'];
    isPresent = json['isPresent'];
    isCheckIn = json['isCheckIn'];
    isCanDelete = json['isCanDelete'];
    isCanEdit = json['isCanEdit'];
    isCanShow = json['isCanShow'];
    createdAtHuman = json['created_at_human'];
    updatedAtHuman = json['updated_at_human'];
    deletedAtHuman = json['deleted_at_human'];
    createdAtDateTime = json['createdAtDateTime'] != null
        ? new CheckInTimeDateTime.fromJson(json['createdAtDateTime'])
        : null;
    updatedAtDateTime = json['updatedAtDateTime'] != null
        ? new CheckInTimeDateTime.fromJson(json['updatedAtDateTime'])
        : null;
    deletedAtDateTime = json['deletedAtDateTime'] != null
        ? new CheckInTimeDateTime.fromJson(json['deletedAtDateTime'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['visit_type_id'] = this.visitTypeId;
    data['check_in_time'] = this.checkInTime;
    data['date'] = this.date;
    data['status'] = this.status;
    data['picture'] = this.picture;
    data['lat'] = this.lat;
    data['lng'] = this.lng;
    data['distance_in_kilometers'] = this.distanceInKilometers;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['pictureUrl'] = this.pictureUrl;
    if (this.checkInTimeDateTime != null) {
      data['checkInTimeDateTime'] = this.checkInTimeDateTime!.toJson();
    }
    if (this.dateDateTime != null) {
      data['dateDateTime'] = this.dateDateTime!.toJson();
    }
    data['isTooFaster'] = this.isTooFaster;
    data['isPresent'] = this.isPresent;
    data['isCheckIn'] = this.isCheckIn;
    data['isCanDelete'] = this.isCanDelete;
    data['isCanEdit'] = this.isCanEdit;
    data['isCanShow'] = this.isCanShow;
    data['created_at_human'] = this.createdAtHuman;
    data['updated_at_human'] = this.updatedAtHuman;
    data['deleted_at_human'] = this.deletedAtHuman;
    if (this.createdAtDateTime != null) {
      data['createdAtDateTime'] = this.createdAtDateTime!.toJson();
    }
    if (this.updatedAtDateTime != null) {
      data['updatedAtDateTime'] = this.updatedAtDateTime!.toJson();
    }
    if (this.deletedAtDateTime != null) {
      data['deletedAtDateTime'] = this.deletedAtDateTime!.toJson();
    }
    return data;
  }
}

class CheckInTimeDateTime {
  int? hour;
  String? hourString;
  int? minute;
  String? minuteString;
  String? hourMinuteString;
  String? yearMonthDate;
  String? yearMonth;
  String? year;
  String? month;
  String? monthYearHuman;
  String? dayDateMonthYearHuman;
  String? dayDateMonthHuman;
  String? dateMonthHuman;
  String? dayTime;
  String? timezone;

  CheckInTimeDateTime(
      {this.hour,
      this.hourString,
      this.minute,
      this.minuteString,
      this.hourMinuteString,
      this.yearMonthDate,
      this.yearMonth,
      this.year,
      this.month,
      this.monthYearHuman,
      this.dayDateMonthYearHuman,
      this.dayDateMonthHuman,
      this.dateMonthHuman,
      this.dayTime,
      this.timezone});

  CheckInTimeDateTime.fromJson(Map<String, dynamic> json) {
    hour = json['hour'];
    hourString = json['hour_string'];
    minute = json['minute'];
    minuteString = json['minute_string'];
    hourMinuteString = json['hour_minute_string'];
    yearMonthDate = json['year_month_date'];
    yearMonth = json['year_month'];
    year = json['year'];
    month = json['month'];
    monthYearHuman = json['month_year_human'];
    dayDateMonthYearHuman = json['day_date_month_year_human'];
    dayDateMonthHuman = json['day_date_month_human'];
    dateMonthHuman = json['date_month_human'];
    dayTime = json['day_time'];
    timezone = json['timezone'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['hour'] = this.hour;
    data['hour_string'] = this.hourString;
    data['minute'] = this.minute;
    data['minute_string'] = this.minuteString;
    data['hour_minute_string'] = this.hourMinuteString;
    data['year_month_date'] = this.yearMonthDate;
    data['year_month'] = this.yearMonth;
    data['year'] = this.year;
    data['month'] = this.month;
    data['month_year_human'] = this.monthYearHuman;
    data['day_date_month_year_human'] = this.dayDateMonthYearHuman;
    data['day_date_month_human'] = this.dayDateMonthHuman;
    data['date_month_human'] = this.dateMonthHuman;
    data['day_time'] = this.dayTime;
    data['timezone'] = this.timezone;
    return data;
  }
}