import 'package:flutter/material.dart';
import 'package:geoabsensi/infrastructure/services/theme_service.dart';
import 'package:geoabsensi/infrastructure/theme/Sizing.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';

import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart' show Skeletonizer;

import 'controllers/break_time.controller.dart';

class BreakTimeScreen extends GetView<BreakTimeController> {
  BreakTimeScreen({super.key});

  var breakTimeController = Get.find<BreakTimeController>();
  var themeService = Get.find<ThemeService>();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Skeletonizer(
        enabled: breakTimeController.showBreakTimeButtonSkeleton.value,
        child: SizedBox(
          height: Sizing.h126px,
          child: GestureDetector(
            onTap: () {
              breakTimeController.breakTimeAction();
            },
            child: Card(
              color: breakTimeController.breakTimeButtonColor.value,
              child: Container(
                padding: EdgeInsets.all(Sizing.a8px),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.coffee,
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
                      breakTimeController.breakTimeString.value.tr,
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
