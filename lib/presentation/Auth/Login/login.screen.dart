import 'package:flutter/material.dart';
import 'package:geoabsensi/infrastructure/services/theme_service.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart';

import 'package:get/get.dart';
import 'package:geoabsensi/presentation/Auth/Login/layouts/BodyLayout.dart';

import 'controllers/login.controller.dart';

class LoginScreen extends GetView<LoginController> {
  LoginScreen({super.key});

  var themeService = Get.find<ThemeService>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:
            themeService.getDefaultThemeData()!.scaffoldBackgroundColor,
        elevation: 0,
      ),
      body: BodyLayout(),
    );
  }
}
