import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geoabsensi/core/widgets/CustomMenuSelection.dart';
import 'package:geoabsensi/infrastructure/services/application_service.dart';
import 'package:geoabsensi/infrastructure/services/geolocator_service.dart';
import 'package:geoabsensi/infrastructure/services/theme_service.dart';
import 'package:geoabsensi/infrastructure/theme/Sizing.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';
import 'package:geoabsensi/presentation/Auth/Login/controllers/login.controller.dart';
import 'package:geoabsensi/presentation/Home/StartTrip/controllers/start_trip.controller.dart';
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
  var startTripController = Get.find<StartTripController>();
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
            SizedBox(
              height: Sizing.h32px,
            ),
            Obx(
              () => Row(
                children: [
                  Text(
                    "start_date".tr,
                    style: AppTextStyles.titleLargeRegular,
                  ),
                  Skeletonizer(
                    enabled: applicationService.hourMinuteStringSkeleton.value,
                    child: Text(
                      ": ${applicationService.application.value?.datetime?.dayDateMonthHuman}",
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
              () => CustomMenuSelection(
                callback: (dynamic selectedString) {
                  startTripController.store(selectedString);
                },
                types: startTripController.tripTypes.value,
                buttonString: "start_trip_now".tr,
              ),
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
