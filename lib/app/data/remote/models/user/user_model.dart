class User {
  int? id;
  String? name;
  String? username;
  String? email;
  String? emailVerifiedAt;
  String? profilePicture;
  String? level;
  String? status;
  int? isUserLogin;
  String? display;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  int? attendancesCount;
  int? visitsCount;
  NameCase? nameCase;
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
  String? userCanLoginReason;
  Employee? employee;
  UserShift? userShift;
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
      this.attendancesCount,
      this.visitsCount,
      this.nameCase,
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
      this.employee,
      this.userShift,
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
    attendancesCount = json['attendances_count'];
    visitsCount = json['visits_count'];
    nameCase = json['nameCase'] != null
        ? new NameCase.fromJson(json['nameCase'])
        : null;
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
    employee = json['employee'] != null
        ? new Employee.fromJson(json['employee'])
        : null;
    userShift = json['user_shift'] != null
        ? new UserShift.fromJson(json['user_shift'])
        : null;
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
    data['attendances_count'] = this.attendancesCount;
    data['visits_count'] = this.visitsCount;
    if (this.nameCase != null) {
      data['nameCase'] = this.nameCase!.toJson();
    }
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
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    if (this.userShift != null) {
      data['user_shift'] = this.userShift!.toJson();
    }
    if (this.notification != null) {
      data['notification'] = this.notification!.toJson();
    }
    return data;
  }
}

class NameCase {
  String? pascal;
  String? camel;
  String? upper;
  String? lcfirst;
  String? ucwords;

  NameCase({this.pascal, this.camel, this.upper, this.lcfirst, this.ucwords});

  NameCase.fromJson(Map<String, dynamic> json) {
    pascal = json['pascal'];
    camel = json['camel'];
    upper = json['upper'];
    lcfirst = json['lcfirst'];
    ucwords = json['ucwords'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['pascal'] = this.pascal;
    data['camel'] = this.camel;
    data['upper'] = this.upper;
    data['lcfirst'] = this.lcfirst;
    data['ucwords'] = this.ucwords;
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

class Employee {
  int? id;
  int? userId;
  int? titleId;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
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
  int? basicSalary;
  int? penaltyPerLate;
  int? mealAllowancePerPresent;
  int? transportAllowancePerPresent;
  int? overTimePayPerHours;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  Title(
      {this.id,
      this.name,
      this.basicSalary,
      this.penaltyPerLate,
      this.mealAllowancePerPresent,
      this.transportAllowancePerPresent,
      this.overTimePayPerHours,
      this.createdAt,
      this.updatedAt,
      this.deletedAt});

  Title.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    basicSalary = json['basic_salary'];
    penaltyPerLate = json['penalty_per_late'];
    mealAllowancePerPresent = json['meal_allowance_per_present'];
    transportAllowancePerPresent = json['transport_allowance_per_present'];
    overTimePayPerHours = json['overTime_pay_per_hours'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['basic_salary'] = this.basicSalary;
    data['penalty_per_late'] = this.penaltyPerLate;
    data['meal_allowance_per_present'] = this.mealAllowancePerPresent;
    data['transport_allowance_per_present'] = this.transportAllowancePerPresent;
    data['overTime_pay_per_hours'] = this.overTimePayPerHours;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    return data;
  }
}

class UserShift {
  int? id;
  int? userId;
  int? shiftId;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  UserShift(
      {this.id,
      this.userId,
      this.shiftId,
      this.createdAt,
      this.updatedAt,
      this.deletedAt});

  UserShift.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    shiftId = json['shift_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['shift_id'] = this.shiftId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    return data;
  }
}

class Notification {
  int? id;
  int? userId;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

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