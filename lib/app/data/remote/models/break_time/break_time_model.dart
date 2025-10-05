import 'package:geoabsensi/app/data/remote/models/attendance/attendance_model.dart';
import 'package:geoabsensi/app/data/remote/models/break_type/break_type_model.dart';
import 'package:geoabsensi/core/helpers/util.dart';

class BreakTime {
  int? id;
  int? attendanceId;
  int? breakTypeId;
  String? startTime;
  String? endTime;
  String? date;
  double? durationInMinutes;
  String? status;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  StartTimeDateTime? startTimeDateTime;
  StartTimeDateTime? endTimeDateTime;
  StartTimeDateTime? dateDateTime;
  bool? isStarted;
  bool? isEnded;
  bool? isCanEnd;
  bool? isCanBreak;
  Attendance? attendance;
  BreakType? breakType;

  BreakTime(
      {this.id,
      this.attendanceId,
      this.breakTypeId,
      this.startTime,
      this.endTime,
      this.date,
      this.durationInMinutes,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.startTimeDateTime,
      this.endTimeDateTime,
      this.dateDateTime,
      this.isStarted,
      this.isEnded,
      this.isCanEnd,
      this.isCanBreak,
      this.attendance,
      this.breakType});

  BreakTime.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    attendanceId = json['attendance_id'];
    breakTypeId = json['break_type_id'];
    startTime = json['start_time'];
    endTime = json['end_time'];
    date = json['date'];
    durationInMinutes = util.tryParseToDouble(json['duration_in_minutes']);
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    startTimeDateTime = json['startTimeDateTime'] != null
        ? new StartTimeDateTime.fromJson(json['startTimeDateTime'])
        : null;
    endTimeDateTime = json['endTimeDateTime'] != null
        ? new StartTimeDateTime.fromJson(json['endTimeDateTime'])
        : null;
    dateDateTime = json['dateDateTime'] != null
        ? new StartTimeDateTime.fromJson(json['dateDateTime'])
        : null;
    isStarted = json['isStarted'];
    isEnded = json['isEnded'];
    isCanEnd = json['isCanEnd'];
    isCanBreak = json['isCanBreak'];
    attendance = json['attendance'] != null
        ? new Attendance.fromJson(json['attendance'])
        : null;
    breakType = json['break_type'] != null
        ? new BreakType.fromJson(json['break_type'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['attendance_id'] = this.attendanceId;
    data['break_type_id'] = this.breakTypeId;
    data['start_time'] = this.startTime;
    data['end_time'] = this.endTime;
    data['date'] = this.date;
    data['duration_in_minutes'] = this.durationInMinutes;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    if (this.startTimeDateTime != null) {
      data['startTimeDateTime'] = this.startTimeDateTime!.toJson();
    }
    if (this.endTimeDateTime != null) {
      data['endTimeDateTime'] = this.endTimeDateTime!.toJson();
    }
    if (this.dateDateTime != null) {
      data['dateDateTime'] = this.dateDateTime!.toJson();
    }
    data['isStarted'] = this.isStarted;
    data['isEnded'] = this.isEnded;
    data['isCanEnd'] = this.isCanEnd;
    data['isCanBreak'] = this.isCanBreak;
    if (this.attendance != null) {
      data['attendance'] = this.attendance!.toJson();
    }
    if (this.breakType != null) {
      data['break_type'] = this.breakType!.toJson();
    }
    return data;
  }
}

class StartTimeDateTime {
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

  StartTimeDateTime(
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

  StartTimeDateTime.fromJson(Map<String, dynamic> json) {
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
