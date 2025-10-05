import 'package:flutter/material.dart';
import 'package:geoabsensi/infrastructure/theme/app_theme.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ThemeService extends GetxService {
  //TODO: Implement ThemeService

  Rx<ThemeData?> defaultThemeData = Rx<ThemeData?>(null);
  RxBool isDarkMode = false.obs;
  String isDarkModeKey = 'isDarkMode';

  ThemeService() {
    var isDarkMode = GetStorage().read<bool>(isDarkModeKey);

    if (isDarkMode == null) {
      GetStorage().write(isDarkModeKey, false);
    } else {
      this.isDarkMode.value = isDarkMode;
    }
  }

  ThemeData? getDefaultThemeData() {
    var isDarkMode = GetStorage().read<bool>(isDarkModeKey);

    if (!isDarkMode!) {
      defaultThemeData.value = AppTheme.themeDataLight.value;
    } else if (isDarkMode) {
      defaultThemeData.value = AppTheme.themeDataDark.value;
    }

    return defaultThemeData.value;
  }

  toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
    GetStorage().write(isDarkModeKey, isDarkMode.value);

    if (isDarkMode.value) {
      defaultThemeData.value = AppTheme.themeDataDark.value;
    } else {
      defaultThemeData.value = AppTheme.themeDataLight.value;
    }
  }
}
