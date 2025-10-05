import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geoabsensi/core/widgets/CustomMenuSelection.dart';
import 'package:geoabsensi/infrastructure/services/application_service.dart';
import 'package:geoabsensi/infrastructure/services/geolocator_service.dart';
import 'package:geoabsensi/infrastructure/services/theme_service.dart';
import 'package:geoabsensi/infrastructure/theme/Sizing.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';
import 'package:geoabsensi/presentation/Auth/Login/controllers/login.controller.dart';
import 'package:geoabsensi/presentation/Home/StartBreakTime/controllers/start_break_time.controller.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

class BodyLayout extends StatefulWidget {
  const BodyLayout({super.key});

  @override
  State<BodyLayout> createState() => _BodyLayoutState();
}

class _BodyLayoutState extends State<BodyLayout> {
  var themeService = Get.find<ThemeService>();
  var loginController = Get.put(LoginController());
  var applicationService = Get.find<ApplicationService>();
  var startBreakController = Get.find<StartBreakTimeController>();
  var geolocatorService = Get.find<GeolocatorService>();

  @override
  void initState() {
    Future.delayed(Duration.zero, () {
      themeService.defaultThemeData.listen((p0) {
        if (mounted) {
          setState(() {});
        }
      });

      applicationService.getApplication();
      geolocatorService.getPosition();
    });

    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: Sizing.w16px),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Obx(
              () => Row(
                children: [
                  Text(
                    "start_time".tr,
                    style: AppTextStyles.titleLargeRegular,
                  ),
                  Skeletonizer(
                    enabled: applicationService.hourMinuteStringSkeleton.value,
                    child: Text(
                      ": ${applicationService.hourMinuteString.value}",
                      style: AppTextStyles.titleLargeBold,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: Sizing.h12px,
            ),
            Obx(
            () {
              startBreakController.breakTypes.value;
              return CustomMenuSelection(
                callback: (dynamic selectedString) {
                  startBreakController.store(selectedString);
                },
                types: startBreakController.breakTypes.value,
                buttonString: "start_break_time_now".tr,
              );
            },
            ),
            SizedBox(
              height: Sizing.h12px,
            ),
            SizedBox(
              height: Sizing.h12px,
            ),
          ],
        ),
      ),
    );
  }
}
