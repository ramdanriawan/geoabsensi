import 'package:geoabsensi/app/data/remote/models/trip_type/trip_type_model.dart';

class Trip {
  int? id;
  int? employeeId;
  int? tripTypeId;
  String? startDate;
  String? endDate;
  String? date;
  int? durationInHours;
  String? status;
  String? createdAt;
  String? updatedAt;
  Null deletedAt;
  bool? isWaiting;
  bool? isStarted;
  bool? isEnded;
  StartDateDateTime? startDateDateTime;
  StartDateDateTime? endDateDateTime;
  StartDateDateTime? dateDateTime;
  TripType? tripType;

  Trip(
      {this.id,
      this.employeeId,
      this.tripTypeId,
      this.startDate,
      this.endDate,
      this.date,
      this.durationInHours,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.isWaiting,
      this.isStarted,
      this.isEnded,
      this.startDateDateTime,
      this.endDateDateTime,
      this.dateDateTime,
      this.tripType});

  Trip.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    employeeId = json['employee_id'];
    tripTypeId = json['trip_type_id'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    date = json['date'];
    durationInHours = json['duration_in_hours'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    isWaiting = json['isWaiting'];
    isStarted = json['isStarted'];
    isEnded = json['isEnded'];
    startDateDateTime = json['startDateDateTime'] != null
        ? StartDateDateTime.fromJson(json['startDateDateTime'])
        : null;
    endDateDateTime = json['endDateDateTime'] != null
        ? StartDateDateTime.fromJson(json['endDateDateTime'])
        : null;
    dateDateTime = json['dateDateTime'] != null
        ? StartDateDateTime.fromJson(json['dateDateTime'])
        : null;
    tripType = json['trip_type'] != null
        ? TripType.fromJson(json['trip_type'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['employee_id'] = employeeId;
    data['trip_type_id'] = tripTypeId;
    data['start_date'] = startDate;
    data['end_date'] = endDate;
    data['date'] = date;
    data['duration_in_hours'] = durationInHours;
    data['status'] = status;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    data['isWaiting'] = isWaiting;
    data['isStarted'] = isStarted;
    data['isEnded'] = isEnded;
    if (startDateDateTime != null) {
      data['startDateDateTime'] = startDateDateTime!.toJson();
    }
    if (endDateDateTime != null) {
      data['endDateDateTime'] = endDateDateTime!.toJson();
    }
    if (dateDateTime != null) {
      data['dateDateTime'] = dateDateTime!.toJson();
    }
    if (tripType != null) {
      data['trip_type'] = tripType!.toJson();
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
