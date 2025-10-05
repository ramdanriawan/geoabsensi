import 'package:copy_with_extension/copy_with_extension.dart';


part 'user_shift_model.g.dart';

@CopyWith()
class UserShiftModel {
  int? id;
  int? userId;
  int? shiftId;
  String? createdAt;
  String? updatedAt;
  Null? deletedAt;
  User? user;
  Shift? shift;
  CreatedAtDateTime? createdAtDateTime;
  CreatedAtDateTime? updatedAtDateTime;
  CreatedAtDateTime? deletedAtDateTime;
  bool? isCanDelete;

  UserShiftModel(
      {this.id,
      this.userId,
      this.shiftId,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.user,
      this.shift,
      this.createdAtDateTime,
      this.updatedAtDateTime,
      this.deletedAtDateTime,
      this.isCanDelete});

  UserShiftModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    shiftId = json['shift_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    shift = json['shift'] != null ? new Shift.fromJson(json['shift']) : null;
    createdAtDateTime = json['createdAtDateTime'] != null
        ? new CreatedAtDateTime.fromJson(json['createdAtDateTime'])
        : null;
    updatedAtDateTime = json['updatedAtDateTime'] != null
        ? new CreatedAtDateTime.fromJson(json['updatedAtDateTime'])
        : null;
    deletedAtDateTime = json['deletedAtDateTime'] != null
        ? new CreatedAtDateTime.fromJson(json['deletedAtDateTime'])
        : null;
    isCanDelete = json['isCanDelete'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['shift_id'] = this.shiftId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    if (this.shift != null) {
      data['shift'] = this.shift!.toJson();
    }
    if (this.createdAtDateTime != null) {
      data['createdAtDateTime'] = this.createdAtDateTime!.toJson();
    }
    if (this.updatedAtDateTime != null) {
      data['updatedAtDateTime'] = this.updatedAtDateTime!.toJson();
    }
    if (this.deletedAtDateTime != null) {
      data['deletedAtDateTime'] = this.deletedAtDateTime!.toJson();
    }
    data['isCanDelete'] = this.isCanDelete;
    return data;
  }
}

class User {
  int? id;
  String? name;
  String? username;
  String? email;
  Null? emailVerifiedAt;
  String? profilePicture;
  String? level;
  String? status;
  int? isUserLogin;
  Null? display;
  String? createdAt;
  String? updatedAt;
  Null? deletedAt;
  bool? isAnonymous;
  bool? isEmployee;
  bool? isAdmin;
  bool? isCanDelete;
  String? createdAtHuman;
  String? updatedAtHuman;
  String? deletedAtHuman;
  CreatedAtDateTime? createdAtDateTime;
  CreatedAtDateTime? updatedAtDateTime;
  CreatedAtDateTime? deletedAtDateTime;
  bool? isUserCanLogin;
  String? profilePictureUrl;
  String? profilePictureHtml;
  Null? userCanLoginReason;
  Notification? notification;

  User(
      {this.id,
      this.name,
      this.username,
      this.email,
      this.emailVerifiedAt,
      this.profilePicture,
      this.level,
      this.status,
      this.isUserLogin,
      this.display,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.isAnonymous,
      this.isEmployee,
      this.isAdmin,
      this.isCanDelete,
      this.createdAtHuman,
      this.updatedAtHuman,
      this.deletedAtHuman,
      this.createdAtDateTime,
      this.updatedAtDateTime,
      this.deletedAtDateTime,
      this.isUserCanLogin,
      this.profilePictureUrl,
      this.profilePictureHtml,
      this.userCanLoginReason,
      this.notification});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    username = json['username'];
    email = json['email'];
    emailVerifiedAt = json['email_verified_at'];
    profilePicture = json['profile_picture'];
    level = json['level'];
    status = json['status'];
    isUserLogin = json['isUserLogin'];
    display = json['display'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    isAnonymous = json['isAnonymous'];
    isEmployee = json['isEmployee'];
    isAdmin = json['isAdmin'];
    isCanDelete = json['isCanDelete'];
    createdAtHuman = json['created_at_human'];
    updatedAtHuman = json['updated_at_human'];
    deletedAtHuman = json['deleted_at_human'];
    createdAtDateTime = json['createdAtDateTime'] != null
        ? new CreatedAtDateTime.fromJson(json['createdAtDateTime'])
        : null;
    updatedAtDateTime = json['updatedAtDateTime'] != null
        ? new CreatedAtDateTime.fromJson(json['updatedAtDateTime'])
        : null;
    deletedAtDateTime = json['deletedAtDateTime'] != null
        ? new CreatedAtDateTime.fromJson(json['deletedAtDateTime'])
        : null;
    isUserCanLogin = json['isUserCanLogin'];
    profilePictureUrl = json['profilePictureUrl'];
    profilePictureHtml = json['profilePictureHtml'];
    userCanLoginReason = json['userCanLoginReason'];
    notification = json['notification'] != null
        ? new Notification.fromJson(json['notification'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['username'] = this.username;
    data['email'] = this.email;
    data['email_verified_at'] = this.emailVerifiedAt;
    data['profile_picture'] = this.profilePicture;
    data['level'] = this.level;
    data['status'] = this.status;
    data['isUserLogin'] = this.isUserLogin;
    data['display'] = this.display;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['isAnonymous'] = this.isAnonymous;
    data['isEmployee'] = this.isEmployee;
    data['isAdmin'] = this.isAdmin;
    data['isCanDelete'] = this.isCanDelete;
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
    data['isUserCanLogin'] = this.isUserCanLogin;
    data['profilePictureUrl'] = this.profilePictureUrl;
    data['profilePictureHtml'] = this.profilePictureHtml;
    data['userCanLoginReason'] = this.userCanLoginReason;
    if (this.notification != null) {
      data['notification'] = this.notification!.toJson();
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

class Notification {
  int? id;
  int? userId;
  String? createdAt;
  String? updatedAt;
  Null? deletedAt;

  Notification(
      {this.id, this.userId, this.createdAt, this.updatedAt, this.deletedAt});

  Notification.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    return data;
  }
}

class Shift {
  int? id;
  String? name;
  String? startTime;
  String? endTime;
  Null? description;
  String? createdAt;
  String? updatedAt;
  Null? deletedAt;
  bool? isCanDelete;
  CreatedAtDateTime? startTimeDateTime;
  CreatedAtDateTime? endTimeDateTime;
  CreatedAtDateTime? createdAtDateTime;
  CreatedAtDateTime? updatedAtDateTime;
  CreatedAtDateTime? deletedAtDateTime;

  Shift(
      {this.id,
      this.name,
      this.startTime,
      this.endTime,
      this.description,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.isCanDelete,
      this.startTimeDateTime,
      this.endTimeDateTime,
      this.createdAtDateTime,
      this.updatedAtDateTime,
      this.deletedAtDateTime});

  Shift.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    startTime = json['start_time'];
    endTime = json['end_time'];
    description = json['description'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    isCanDelete = json['isCanDelete'];
    startTimeDateTime = json['startTimeDateTime'] != null
        ? new CreatedAtDateTime.fromJson(json['startTimeDateTime'])
        : null;
    endTimeDateTime = json['endTimeDateTime'] != null
        ? new CreatedAtDateTime.fromJson(json['endTimeDateTime'])
        : null;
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
    data['start_time'] = this.startTime;
    data['end_time'] = this.endTime;
    data['description'] = this.description;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['isCanDelete'] = this.isCanDelete;
    if (this.startTimeDateTime != null) {
      data['startTimeDateTime'] = this.startTimeDateTime!.toJson();
    }
    if (this.endTimeDateTime != null) {
      data['endTimeDateTime'] = this.endTimeDateTime!.toJson();
    }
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