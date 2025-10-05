class PaySlip {
  int? id;
  int? userId;
  String? date;
  String? periodStart;
  String? periodEnd;
  int? basicSalary;
  int? mealAllowance;
  int? transportAllowance;
  int? overTimePay;
  int? bonus;
  int? totalEarnings;
  int? deductionBpjsKesehatan;
  int? deductionBpjsKetenagakerjaan;
  int? deductionPph21;
  int? deductionLateOrLeave;
  int? totalDeductions;
  int? netSalary;
  String? note;
  String? status;
  String? createdAt;
  String? updatedAt;
  Null? deletedAt;
  String? periodStartHuman;
  String? periodEndHuman;
  String? basicSalaryString;
  String? mealAllowanceString;
  String? transportallowanceString;
  String? overTimePayString;
  String? bonusString;
  String? totalEarningsString;
  String? deductionBpjsKesehatanString;
  String? deductionBpjsKetenagaKerjaanString;
  String? deductionPph21String;
  String? deductionLateOrLeaveString;
  String? totalDeductionString;
  String? netSalaryString;
  AttendanceSummary? attendanceSummary;
  String? approvedBy;
  ApprovedAt? approvedAt;
  String? createdAtHuman;
  String? updatedAtHuman;
  String? deletedAtHuman;
  ApprovedAt? dateDateTime;
  ApprovedAt? createdAtDateTime;
  ApprovedAt? updatedAtDateTime;
  ApprovedAt? deletedAtDateTime;
  ApprovedAt? periodStartDateTime;
  ApprovedAt? periodEndDateTime;
  bool? isCanDelete;
  bool? isCanEdit;
  User? user;

  PaySlip(
      {this.id,
      this.userId,
      this.date,
      this.periodStart,
      this.periodEnd,
      this.basicSalary,
      this.mealAllowance,
      this.transportAllowance,
      this.overTimePay,
      this.bonus,
      this.totalEarnings,
      this.deductionBpjsKesehatan,
      this.deductionBpjsKetenagakerjaan,
      this.deductionPph21,
      this.deductionLateOrLeave,
      this.totalDeductions,
      this.netSalary,
      this.note,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.periodStartHuman,
      this.periodEndHuman,
      this.basicSalaryString,
      this.mealAllowanceString,
      this.transportallowanceString,
      this.overTimePayString,
      this.bonusString,
      this.totalEarningsString,
      this.deductionBpjsKesehatanString,
      this.deductionBpjsKetenagaKerjaanString,
      this.deductionPph21String,
      this.deductionLateOrLeaveString,
      this.totalDeductionString,
      this.netSalaryString,
      this.attendanceSummary,
      this.approvedBy,
      this.approvedAt,
      this.createdAtHuman,
      this.updatedAtHuman,
      this.deletedAtHuman,
      this.dateDateTime,
      this.createdAtDateTime,
      this.updatedAtDateTime,
      this.deletedAtDateTime,
      this.periodStartDateTime,
      this.periodEndDateTime,
      this.isCanDelete,
      this.isCanEdit,
      this.user});

  PaySlip.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    date = json['date'];
    periodStart = json['period_start'];
    periodEnd = json['period_end'];
    basicSalary = json['basic_salary'];
    mealAllowance = json['meal_allowance'];
    transportAllowance = json['transport_allowance'];
    overTimePay = json['overTime_pay'];
    bonus = json['bonus'];
    totalEarnings = json['total_earnings'];
    deductionBpjsKesehatan = json['deduction_bpjs_kesehatan'];
    deductionBpjsKetenagakerjaan = json['deduction_bpjs_ketenagakerjaan'];
    deductionPph21 = json['deduction_pph21'];
    deductionLateOrLeave = json['deduction_late_or_leave'];
    totalDeductions = json['total_deductions'];
    netSalary = json['net_salary'];
    note = json['note'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    periodStartHuman = json['periodStartHuman'];
    periodEndHuman = json['periodEndHuman'];
    basicSalaryString = json['basicSalaryString'];
    mealAllowanceString = json['mealAllowanceString'];
    transportallowanceString = json['transportallowanceString'];
    overTimePayString = json['overTimePayString'];
    bonusString = json['bonusString'];
    totalEarningsString = json['totalEarningsString'];
    deductionBpjsKesehatanString = json['deductionBpjsKesehatanString'];
    deductionBpjsKetenagaKerjaanString =
        json['deductionBpjsKetenagaKerjaanString'];
    deductionPph21String = json['deductionPph21String'];
    deductionLateOrLeaveString = json['deductionLateOrLeaveString'];
    totalDeductionString = json['totalDeductionString'];
    netSalaryString = json['netSalaryString'];
    attendanceSummary = json['attendanceSummary'] != null
        ? new AttendanceSummary.fromJson(json['attendanceSummary'])
        : null;
    approvedBy = json['approvedBy'];
    approvedAt = json['approvedAt'] != null
        ? new ApprovedAt.fromJson(json['approvedAt'])
        : null;
    createdAtHuman = json['created_at_human'];
    updatedAtHuman = json['updated_at_human'];
    deletedAtHuman = json['deleted_at_human'];
    dateDateTime = json['dateDateTime'] != null
        ? new ApprovedAt.fromJson(json['dateDateTime'])
        : null;
    createdAtDateTime = json['createdAtDateTime'] != null
        ? new ApprovedAt.fromJson(json['createdAtDateTime'])
        : null;
    updatedAtDateTime = json['updatedAtDateTime'] != null
        ? new ApprovedAt.fromJson(json['updatedAtDateTime'])
        : null;
    deletedAtDateTime = json['deletedAtDateTime'] != null
        ? new ApprovedAt.fromJson(json['deletedAtDateTime'])
        : null;
    periodStartDateTime = json['periodStartDateTime'] != null
        ? new ApprovedAt.fromJson(json['periodStartDateTime'])
        : null;
    periodEndDateTime = json['periodEndDateTime'] != null
        ? new ApprovedAt.fromJson(json['periodEndDateTime'])
        : null;
    isCanDelete = json['isCanDelete'];
    isCanEdit = json['isCanEdit'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['date'] = this.date;
    data['period_start'] = this.periodStart;
    data['period_end'] = this.periodEnd;
    data['basic_salary'] = this.basicSalary;
    data['meal_allowance'] = this.mealAllowance;
    data['transport_allowance'] = this.transportAllowance;
    data['overTime_pay'] = this.overTimePay;
    data['bonus'] = this.bonus;
    data['total_earnings'] = this.totalEarnings;
    data['deduction_bpjs_kesehatan'] = this.deductionBpjsKesehatan;
    data['deduction_bpjs_ketenagakerjaan'] = this.deductionBpjsKetenagakerjaan;
    data['deduction_pph21'] = this.deductionPph21;
    data['deduction_late_or_leave'] = this.deductionLateOrLeave;
    data['total_deductions'] = this.totalDeductions;
    data['net_salary'] = this.netSalary;
    data['note'] = this.note;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['periodStartHuman'] = this.periodStartHuman;
    data['periodEndHuman'] = this.periodEndHuman;
    data['basicSalaryString'] = this.basicSalaryString;
    data['mealAllowanceString'] = this.mealAllowanceString;
    data['transportallowanceString'] = this.transportallowanceString;
    data['overTimePayString'] = this.overTimePayString;
    data['bonusString'] = this.bonusString;
    data['totalEarningsString'] = this.totalEarningsString;
    data['deductionBpjsKesehatanString'] = this.deductionBpjsKesehatanString;
    data['deductionBpjsKetenagaKerjaanString'] =
        this.deductionBpjsKetenagaKerjaanString;
    data['deductionPph21String'] = this.deductionPph21String;
    data['deductionLateOrLeaveString'] = this.deductionLateOrLeaveString;
    data['totalDeductionString'] = this.totalDeductionString;
    data['netSalaryString'] = this.netSalaryString;
    if (this.attendanceSummary != null) {
      data['attendanceSummary'] = this.attendanceSummary!.toJson();
    }
    data['approvedBy'] = this.approvedBy;
    if (this.approvedAt != null) {
      data['approvedAt'] = this.approvedAt!.toJson();
    }
    data['created_at_human'] = this.createdAtHuman;
    data['updated_at_human'] = this.updatedAtHuman;
    data['deleted_at_human'] = this.deletedAtHuman;
    if (this.dateDateTime != null) {
      data['dateDateTime'] = this.dateDateTime!.toJson();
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
    if (this.periodStartDateTime != null) {
      data['periodStartDateTime'] = this.periodStartDateTime!.toJson();
    }
    if (this.periodEndDateTime != null) {
      data['periodEndDateTime'] = this.periodEndDateTime!.toJson();
    }
    data['isCanDelete'] = this.isCanDelete;
    data['isCanEdit'] = this.isCanEdit;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}

class AttendanceSummary {
  int? presentDays;
  int? notPresentDays;
  int? offDays;
  int? sickDays;
  int? lateCount;
  int? overTimeHours;
  int? visitCounts;
  int? tripCounts;

  AttendanceSummary(
      {this.presentDays,
      this.notPresentDays,
      this.offDays,
      this.sickDays,
      this.lateCount,
      this.overTimeHours,
      this.visitCounts,
      this.tripCounts});

  AttendanceSummary.fromJson(Map<String, dynamic> json) {
    presentDays = json['present_days'];
    notPresentDays = json['not_present_days'];
    offDays = json['off_days'];
    sickDays = json['sick_days'];
    lateCount = json['late_count'];
    overTimeHours = json['overTime_hours'];
    visitCounts = json['visit_counts'];
    tripCounts = json['trip_counts'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['present_days'] = this.presentDays;
    data['not_present_days'] = this.notPresentDays;
    data['off_days'] = this.offDays;
    data['sick_days'] = this.sickDays;
    data['late_count'] = this.lateCount;
    data['overTime_hours'] = this.overTimeHours;
    data['visit_counts'] = this.visitCounts;
    data['trip_counts'] = this.tripCounts;
    return data;
  }
}

class ApprovedAt {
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

  ApprovedAt(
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

  ApprovedAt.fromJson(Map<String, dynamic> json) {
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
  Employee? employee;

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
      this.employee});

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
    employee = json['employee'] != null
        ? new Employee.fromJson(json['employee'])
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
  int? basicSalary;
  int? penaltyPerLate;
  int? mealAllowancePerPresent;
  int? transportAllowancePerPresent;
  int? overTimePayPerHours;
  String? createdAt;
  String? updatedAt;
  Null? deletedAt;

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