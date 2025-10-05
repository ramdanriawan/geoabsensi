import 'package:geoabsensi/core/helpers/util.dart';

class BreakType {
  int? id;
  String? name;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  int? breakTimesCount;
  bool? isCanDelete;
  String? startTimeDateTime;
  String? endTimeDateTime;
  CreatedAtDateTime? createdAtDateTime;
  CreatedAtDateTime? updatedAtDateTime;
  CreatedAtDateTime? deletedAtDateTime;

  BreakType(
      {this.id,
      this.name,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.breakTimesCount,
      this.isCanDelete,
      this.startTimeDateTime,
      this.endTimeDateTime,
      this.createdAtDateTime,
      this.updatedAtDateTime,
      this.deletedAtDateTime});

  BreakType.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    breakTimesCount = json['break_times_count'];
    isCanDelete = json['isCanDelete'];
    startTimeDateTime = json['startTimeDateTime'];
    endTimeDateTime = json['endTimeDateTime'];
    createdAtDateTime = json['createdAtDateTime'] != null
        ? new CreatedAtDateTime.fromJson(json['createdAtDateTime'])
        : null;
    updatedAtDateTime = json['updatedAtDateTime'] != null
        ? new CreatedAtDateTime.fromJson(json['updatedAtDateTime'])
        : null;
    deletedAtDateTime = json['deletedAtDateTime'] != null
        ? new CreatedAtDateTime.fromJson(json['deletedAtDateTime'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['break_times_count'] = this.breakTimesCount;
    data['isCanDelete'] = this.isCanDelete;
    data['startTimeDateTime'] = this.startTimeDateTime;
    data['endTimeDateTime'] = this.endTimeDateTime;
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

class CreatedAtDateTime {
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

  CreatedAtDateTime(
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

  CreatedAtDateTime.fromJson(Map<String, dynamic> json) {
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