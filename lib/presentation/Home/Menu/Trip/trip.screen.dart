import 'package:flutter/material.dart';
import 'package:geoabsensi/infrastructure/services/theme_service.dart';
import 'package:geoabsensi/infrastructure/theme/Sizing.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';
import 'package:geoabsensi/presentation/Home/Menu/Trip/controllers/trip.controller.dart';

import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart' show Skeletonizer;

class TripScreen extends GetView<TripController> {
  TripScreen({super.key});

  var tripController = Get.find<TripController>();
  var themeService = Get.find<ThemeService>();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Skeletonizer(
        enabled: tripController.showTripButtonSkeleton.value,
        child: SizedBox(
          height: Sizing.h126px,
          child: GestureDetector(
            onTap: () {
              tripController.tripAction();
            },
            child: Card(
              color: tripController.tripButtonColor.value,
              child: Container(
                padding: EdgeInsets.all(Sizing.a8px),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.flight_takeoff,
                      color: themeService
                          .getDefaultThemeData()!
                          .colorScheme
                          .primary,
                    ),
                    SizedBox(
                      height: Sizing.h8px,
                    ),
                    //
                    Text(
                      tripController.tripString.value.tr,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodyMediumRegular.copyWith(
                          color: themeService
                              .getDefaultThemeData()!
                              .colorScheme
                              .primary),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
