import 'package:flutter/material.dart';
import 'package:geoabsensi/infrastructure/services/theme_service.dart';
import 'package:geoabsensi/infrastructure/theme/Sizing.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';
import 'package:geoabsensi/presentation/Home/Menu/OffDay/controllers/off_day.controller.dart';

import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart' show Skeletonizer;

class OffDayScreen extends GetView<OffDayController> {
  OffDayScreen({super.key});

  var offDayController = Get.find<OffDayController>();
  var themeService = Get.find<ThemeService>();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Skeletonizer(
        enabled: offDayController.showOffDayButtonSkeleton.value,
        child: SizedBox(
          height: Sizing.h126px,
          child: GestureDetector(
            onTap: () {
              offDayController.offDayAction();
            },
            child: Card(
              color: offDayController.offDayButtonColor.value,
              child: Container(
                padding: EdgeInsets.all(Sizing.a8px),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.beach_access,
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
                      offDayController.offDayString.value.tr,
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
