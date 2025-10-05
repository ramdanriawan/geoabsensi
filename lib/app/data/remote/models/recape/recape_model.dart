class Recape {
  int? present;
  int? late;
  int? absent;
  int? sick;
  int? offDay;
  int? trip;
  StartDateDateTime? startDateDateTime;
  StartDateDateTime? endDateDateTime;
  User? user;

  Recape(
      {this.present,
      this.late,
      this.absent,
      this.sick,
      this.offDay,
      this.trip,
      this.startDateDateTime,
      this.endDateDateTime,
      this.user});

  Recape.fromJson(Map<String, dynamic> json) {
    present = json['present'];
    late = json['late'];
    absent = json['absent'];
    sick = json['sick'];
    offDay = json['offDay'];
    trip = json['trip'];
    startDateDateTime = json['startDateDateTime'] != null
        ? new StartDateDateTime.fromJson(json['startDateDateTime'])
        : null;
    endDateDateTime = json['endDateDateTime'] != null
        ? new StartDateDateTime.fromJson(json['endDateDateTime'])
        : null;
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['present'] = this.present;
    data['late'] = this.late;
    data['absent'] = this.absent;
    data['sick'] = this.sick;
    data['offDay'] = this.offDay;
    data['trip'] = this.trip;
    if (this.startDateDateTime != null) {
      data['startDateDateTime'] = this.startDateDateTime!.toJson();
    }
    if (this.endDateDateTime != null) {
      data['endDateDateTime'] = this.endDateDateTime!.toJson();
    }
    if (this.user != null) {
      data['user'] = this.user!.toJson();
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

class User {
  int? id;
  String? name;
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
  Employee? employee;

  User(
      {this.id,
      this.name,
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
      this.employee});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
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
    employee = json['employee'] != null
        ? new Employee.fromJson(json['employee'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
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
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    return data;
  }
}

class Employee {
  int? id;
  int? userId;
  int? titleId;
  String? createdAt;
  String? updatedAt;
  Null? deletedAt;
  Title? title;

  Employee(
      {this.id,
      this.userId,
      this.titleId,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.title});

  Employee.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    titleId = json['title_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    title = json['title'] != null ? new Title.fromJson(json['title']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['title_id'] = this.titleId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    if (this.title != null) {
      data['title'] = this.title!.toJson();
    }
    return data;
  }
}

class Title {
  int? id;
  String? name;
  String? createdAt;
  String? updatedAt;
  Null? deletedAt;

  Title({this.id, this.name, this.createdAt, this.updatedAt, this.deletedAt});

  Title.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    return data;
  }
}