class ApplicationInfo {
  Organization? organization;
  Datetime? datetime;
  Application? application;

  ApplicationInfo({this.organization, this.datetime, this.application});

  ApplicationInfo.fromJson(Map<String, dynamic> json) {
    organization = json['organization'] != null
        ? Organization.fromJson(json['organization'])
        : null;
    datetime = json['datetime'] != null
        ? Datetime.fromJson(json['datetime'])
        : null;
    application = json['application'] != null
        ? Application.fromJson(json['application'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (organization != null) {
      data['organization'] = organization!.toJson();
    }
    if (datetime != null) {
      data['datetime'] = datetime!.toJson();
    }
    if (application != null) {
      data['application'] = application!.toJson();
    }
    return data;
  }
}

class Organization {
  int? id;
  String? name;
  String? logo;
  String? description;
  double? lat;
  double? lng;
  int? isActive;
  String? createdAt;
  String? updatedAt;
  Null deletedAt;

  Organization(
      {this.id,
      this.name,
      this.logo,
      this.description,
      this.lat,
      this.lng,
      this.isActive,
      this.createdAt,
      this.updatedAt,
      this.deletedAt});

  Organization.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    logo = json['logo'];
    description = json['description'];
    lat = json['lat'];
    lng = json['lng'];
    isActive = json['is_active'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['logo'] = logo;
    data['description'] = description;
    data['lat'] = lat;
    data['lng'] = lng;
    data['is_active'] = isActive;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    return data;
  }
}

class Datetime {
  int? hour;
  String? hourString;
  int? minute;
  String? minuteString;
  String? hourMinuteString;
  String? dayDateMonthYearHuman;
  String? dayDateMonthHuman;
  String? dateMonthHuman;
  String? dayTime;
  String? timezone;

  Datetime(
      {this.hour,
      this.hourString,
      this.minute,
      this.minuteString,
      this.hourMinuteString,
      this.dayDateMonthYearHuman,
      this.dayDateMonthHuman,
      this.dateMonthHuman,
      this.dayTime,
      this.timezone});

  Datetime.fromJson(Map<String, dynamic> json) {
    hour = json['hour'];
    hourString = json['hour_string'];
    minute = json['minute'];
    minuteString = json['minute_string'];
    hourMinuteString = json['hour_minute_string'];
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
    data['day_date_month_year_human'] = dayDateMonthYearHuman;
    data['day_date_month_human'] = dayDateMonthHuman;
    data['date_month_human'] = dateMonthHuman;
    data['day_time'] = dayTime;
    data['timezone'] = timezone;
    return data;
  }
}

class Application {
  int? id;
  String? version;
  String? name;
  String? phone;
  String? email;
  String? developerName;
  String? brand;
  String? website;
  String? releaseDate;
  String? lastUpdate;
  String? termsUrl;
  String? privacyPolicyUrl;
  int? maximumRadiusInMeters;
  int? isActive;
  String? createdAt;
  String? updatedAt;
  Null deletedAt;
  List<Platforms>? platforms;
  List<Locales>? locales;

  Application(
      {this.id,
      this.version,
      this.name,
      this.phone,
      this.email,
      this.developerName,
      this.brand,
      this.website,
      this.releaseDate,
      this.lastUpdate,
      this.termsUrl,
      this.privacyPolicyUrl,
      this.maximumRadiusInMeters,
      this.isActive,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.platforms,
      this.locales});

  Application.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    version = json['version'];
    name = json['name'];
    phone = json['phone'];
    email = json['email'];
    developerName = json['developer_name'];
    brand = json['brand'];
    website = json['website'];
    releaseDate = json['release_date'];
    lastUpdate = json['last_update'];
    termsUrl = json['terms_url'];
    privacyPolicyUrl = json['privacy_policy_url'];
    maximumRadiusInMeters = json['maximum_radius_in_meters'];
    isActive = json['is_active'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    if (json['platforms'] != null) {
      platforms = <Platforms>[];
      json['platforms'].forEach((v) {
        platforms!.add(Platforms.fromJson(v));
      });
    }
    if (json['locales'] != null) {
      locales = <Locales>[];
      json['locales'].forEach((v) {
        locales!.add(Locales.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['version'] = version;
    data['name'] = name;
    data['phone'] = phone;
    data['email'] = email;
    data['developer_name'] = developerName;
    data['brand'] = brand;
    data['website'] = website;
    data['release_date'] = releaseDate;
    data['last_update'] = lastUpdate;
    data['terms_url'] = termsUrl;
    data['privacy_policy_url'] = privacyPolicyUrl;
    data['maximum_radius_in_meters'] = maximumRadiusInMeters;
    data['is_active'] = isActive;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    if (platforms != null) {
      data['platforms'] = platforms!.map((v) => v.toJson()).toList();
    }
    if (locales != null) {
      data['locales'] = locales!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Platforms {
  int? id;
  int? applicationId;
  String? name;
  String? createdAt;
  String? updatedAt;
  Null deletedAt;

  Platforms(
      {this.id,
      this.applicationId,
      this.name,
      this.createdAt,
      this.updatedAt,
      this.deletedAt});

  Platforms.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    applicationId = json['application_id'];
    name = json['name'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['application_id'] = applicationId;
    data['name'] = name;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    return data;
  }
}

class Locales {
  int? id;
  int? applicationId;
  String? name;
  int? isActive;
  String? createdAt;
  String? updatedAt;
  Null deletedAt;

  Locales(
      {this.id,
      this.applicationId,
      this.name,
      this.isActive,
      this.createdAt,
      this.updatedAt,
      this.deletedAt});

  Locales.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    applicationId = json['application_id'];
    name = json['name'];
    isActive = json['is_active'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['application_id'] = applicationId;
    data['name'] = name;
    data['is_active'] = isActive;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    return data;
  }
}