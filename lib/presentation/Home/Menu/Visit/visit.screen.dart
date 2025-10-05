import 'package:flutter/material.dart';
import 'package:geoabsensi/infrastructure/services/theme_service.dart';
import 'package:geoabsensi/infrastructure/theme/Sizing.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';
import 'package:geoabsensi/presentation/Home/Menu/Visit/controllers/visit.controller.dart';

import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart' show Skeletonizer;

class VisitScreen extends GetView<VisitController> {
  VisitScreen({super.key});

  var visitController = Get.find<VisitController>();
  var themeService = Get.find<ThemeService>();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Skeletonizer(
        enabled: visitController.showVisitButtonSkeleton.value,
        child: SizedBox(
          height: Sizing.h126px,
          child: GestureDetector(
            onTap: () {
              visitController.visitAction();
            },
            child: Card(
              color: visitController.visitButtonColor.value,
              child: Container(
                padding: EdgeInsets.all(Sizing.a8px),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.location_on,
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
                      visitController.visitString.value.tr,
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
