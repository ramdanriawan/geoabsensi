import 'package:geoabsensi/app/data/remote/models/off_type/off_type_model.dart';

class OffDay {
  int? id;
  int? employeeId;
  int? offTypeId;
  String? startDate;
  String? endDate;
  String? date;
  int? durationInDays;
  String? status;
  String? createdAt;
  String? updatedAt;
  Null deletedAt;
  bool? isWaiting;
  bool? isStarted;
  bool? isEnded;
  bool? isOnOffDay;
  StartDateDateTime? startDateDateTime;
  StartDateDateTime? endDateDateTime;
  StartDateDateTime? dateDateTime;
  OffType? offType;

  OffDay(
      {this.id,
      this.employeeId,
      this.offTypeId,
      this.startDate,
      this.endDate,
      this.date,
      this.durationInDays,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.isWaiting,
      this.isStarted,
      this.isEnded,
      this.isOnOffDay,
      this.startDateDateTime,
      this.endDateDateTime,
      this.dateDateTime,
      this.offType});

  OffDay.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    employeeId = json['employee_id'];
    offTypeId = json['off_type_id'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    date = json['date'];
    durationInDays = json['duration_in_days'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    isWaiting = json['isWaiting'];
    isStarted = json['isStarted'];
    isEnded = json['isEnded'];
    isOnOffDay = json['isOnOffDay'];
    startDateDateTime = json['startDateDateTime'] != null
        ? StartDateDateTime.fromJson(json['startDateDateTime'])
        : null;
    endDateDateTime = json['endDateDateTime'] != null
        ? StartDateDateTime.fromJson(json['endDateDateTime'])
        : null;
    dateDateTime = json['dateDateTime'] != null
        ? StartDateDateTime.fromJson(json['dateDateTime'])
        : null;
    offType = json['off_type'] != null
        ? OffType.fromJson(json['off_type'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['employee_id'] = employeeId;
    data['off_type_id'] = offTypeId;
    data['start_date'] = startDate;
    data['end_date'] = endDate;
    data['date'] = date;
    data['duration_in_days'] = durationInDays;
    data['status'] = status;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    data['isWaiting'] = isWaiting;
    data['isStarted'] = isStarted;
    data['isEnded'] = isEnded;
    data['isOnOffDay'] = isOnOffDay;
    if (startDateDateTime != null) {
      data['startDateDateTime'] = startDateDateTime!.toJson();
    }
    if (endDateDateTime != null) {
      data['endDateDateTime'] = endDateDateTime!.toJson();
    }
    if (dateDateTime != null) {
      data['dateDateTime'] = dateDateTime!.toJson();
    }
    if (offType != null) {
      data['off_type'] = offType!.toJson();
    }
    return data;
  }
}

class StartDateDateTime {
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

  StartDateDateTime(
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

  StartDateDateTime.fromJson(Map<String, dynamic> json) {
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['hour'] = hour;
    data['hour_string'] = hourString;
    data['minute'] = minute;
    data['minute_string'] = minuteString;
    data['hour_minute_string'] = hourMinuteString;
    data['year_month_date'] = yearMonthDate;
    data['year_month'] = yearMonth;
    data['year'] = year;
    data['month'] = month;
    data['month_year_human'] = monthYearHuman;
    data['day_date_month_year_human'] = dayDateMonthYearHuman;
    data['day_date_month_human'] = dayDateMonthHuman;
    data['date_month_human'] = dateMonthHuman;
    data['day_time'] = dayTime;
    data['timezone'] = timezone;
    return data;
  }
}
