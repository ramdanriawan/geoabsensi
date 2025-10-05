import 'package:geoabsensi/core/helpers/util.dart';

class OverTime {
  int? id;
  int? attendanceId;
  String? startTime;
  String? endTime;
  String? date;
  double? durationInMinutes;
  String? overType;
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
  bool? isAgreed;
  bool? isDisagreed;
  bool? isCanStart;
  bool? isCanOver;

  OverTime(
      {this.id,
      this.attendanceId,
      this.startTime,
      this.endTime,
      this.date,
      this.durationInMinutes,
      this.overType,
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
      this.isAgreed,
      this.isDisagreed,
      this.isCanStart,
      this.isCanOver});

  OverTime.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    attendanceId = json['attendance_id'];
    startTime = json['start_time'];
    endTime = json['end_time'];
    date = json['date'];
    durationInMinutes = util.tryParseToDouble(json['duration_in_minutes']);
    overType = json['over_type'];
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
    isAgreed = json['isAgreed'];
    isDisagreed = json['isDisagreed'];
    isCanStart = json['isCanStart'];
    isCanOver = json['isCanOver'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['attendance_id'] = this.attendanceId;
    data['start_time'] = this.startTime;
    data['end_time'] = this.endTime;
    data['date'] = this.date;
    data['duration_in_minutes'] = this.durationInMinutes;
    data['over_type'] = this.overType;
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
    data['isAgreed'] = this.isAgreed;
    data['isDisagreed'] = this.isDisagreed;
    data['isCanStart'] = this.isCanStart;
    data['isCanOver'] = this.isCanOver;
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