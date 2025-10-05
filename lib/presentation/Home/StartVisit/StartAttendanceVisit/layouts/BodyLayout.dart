import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:geoabsensi/core/widgets/CustomCameraImagePickerContainer.dart';
import 'package:geoabsensi/infrastructure/services/application_service.dart';
import 'package:geoabsensi/infrastructure/services/geolocator_service.dart';
import 'package:geoabsensi/infrastructure/services/theme_service.dart';
import 'package:geoabsensi/infrastructure/theme/Sizing.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';
import 'package:geoabsensi/presentation/Auth/Login/controllers/login.controller.dart';
import 'package:geoabsensi/presentation/Home/StartVisit/StartAttendanceVisit/controllers/start_attendance_visit.controller.dart';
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
  var startAttendanceVisitController = Get.find<StartAttendanceVisitController>();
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
                    style: AppTextStyles.titleMediumRegular,
                  ),
                  Skeletonizer(
                    enabled: applicationService.hourMinuteStringSkeleton.value,
                    child: Text(
                      ": ${applicationService.hourMinuteString.value}",
                      style: AppTextStyles.titleMediumBold,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: Sizing.h12px,
            ),
            Obx(
              () => Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "${"address".tr}: ",
                    style: AppTextStyles.titleMediumRegular,
                  ),
                  Skeletonizer(
                    enabled: geolocatorService.skeletonShow.value,
                    child: SizedBox(
                      width: Sizing.w70Percent,
                      child: Text(
                        geolocatorService.address.value,
                        style: AppTextStyles.titleMediumBold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: Sizing.h12px,
            ),
            Obx(
              () => Row(
                children: [
                  Text(
                    "${"distance".tr}: ",
                    style: AppTextStyles.titleMediumRegular,
                  ),
                  Skeletonizer(
                    enabled: geolocatorService.skeletonShow.value,
                    child: Text(
                      geolocatorService.distanceInMetersString.value,
                      style: AppTextStyles.titleMediumBold,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: Sizing.h12px,
            ),
            Row(
              children: [
                Text(
                  "${"picture".tr}: ",
                  style: AppTextStyles.titleMediumRegular,
                ),
                CustomCameraImagePickerContainer(callback: (File file) {
                  startAttendanceVisitController.picture.value = file;
                },)
              ],
            ),
            SizedBox(
              height: Sizing.h12px,
            ),
            SizedBox(
              height: Sizing.h12px,
            ),
            Row(
              children: [
                Expanded(
                    child: ElevatedButton(
                        onPressed: startAttendanceVisitController.save,
                        child: Text("start_attendance".tr))),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
