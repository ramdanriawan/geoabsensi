import 'package:flutter/material.dart';
import 'package:geoabsensi/infrastructure/services/theme_service.dart';
import 'package:geoabsensi/infrastructure/theme/Sizing.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';

import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart' show Skeletonizer;

import 'controllers/over_time.controller.dart';

class OverTimeScreen extends GetView<OverTimeController> {
  OverTimeScreen({super.key});

  var overTimeController = Get.find<OverTimeController>();
  var themeService = Get.find<ThemeService>();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Skeletonizer(
        enabled: overTimeController.showOverTimeButtonSkeleton.value,
        child: SizedBox(
          height: Sizing.h126px,
          child: GestureDetector(
            onTap: () {
              overTimeController.overTimeAction();
            },
            child: Card(
              color: overTimeController.overTimeButtonColor.value,
              child: Container(
                padding: EdgeInsets.all(Sizing.a8px),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.schedule,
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
                      overTimeController.overTimeString.value.tr,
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
