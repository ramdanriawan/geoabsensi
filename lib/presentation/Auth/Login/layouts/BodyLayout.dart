import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geoabsensi/config.dart';
import 'package:geoabsensi/core/widgets/CustomTextField.dart';
import 'package:geoabsensi/infrastructure/services/theme_service.dart';
import 'package:geoabsensi/infrastructure/theme/Sizing.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';
import 'package:geoabsensi/presentation/Auth/Login/controllers/login.controller.dart';
import 'package:get/get.dart';
import 'package:responsive_screen_utils/responsive_screen_size_extension.dart';

class BodyLayout extends StatefulWidget {
  const BodyLayout({super.key});

  @override
  State<BodyLayout> createState() => _BodyLayoutState();
}

class _BodyLayoutState extends State<BodyLayout> {
  var themeService = Get.find<ThemeService>();
  var loginController = Get.put(LoginController());

  @override
  void initState() {
    Future.delayed(Duration.zero, () {
      themeService.defaultThemeData.listen((p0) {
        if (mounted) {
          setState(() {});
        }
      });
    });

    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            buildLogo(),
            buildLoginForm(),
            buildPrivacyPolicy(),
          ],
        ),
      ),
    );
  }

  buildLoginForm() {
    return Container(
      padding: EdgeInsets.all(10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: Sizing.h20px,
          ),
          CustomTextField.email(
              text: "email".tr,
              editingController: loginController.emailTEC,
              onChanged: (text) {
                return null;
              }),
          SizedBox(
            height: 13.0.h,
          ),
          CustomTextField.password(
              text: "password".tr,
              editingController: loginController.passwordTEC,
              onChanged: (text) {
                return null;
              }),
          SizedBox(
            height: 13.0.h,
          ),
          Row(
            children: [
              Expanded(
                  child: ElevatedButton(
                      onPressed: loginController.login,
                      child: Text("login".tr))),
            ],
          ),
          SizedBox(
            height: 13.0.h,
          ),
        ],
      ),
    );
  }

  buildLogo() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: Sizing.h20px,
        ),
        SizedBox(
          width: Sizing.w120px,
          child: Image.asset(
            "assets/logo.png",
            scale: Sizing.a2px,
          ),
        ),
        SizedBox(
          height: Sizing.h20px,
        ),
        Text(
          ConfigEnvironments.getEnvironments()['app_name']!,
          style: AppTextStyles.titleLargeBold,
        ),
        SizedBox(
          height: Sizing.h10px,
        ),
        Text(
          "please_login".tr,
          style: AppTextStyles.titleSmallRegular,
        ),
      ],
    );
  }

  buildPrivacyPolicy() {
    return Text("");
  }
}
