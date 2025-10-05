import 'package:flutter/material.dart';
import 'package:geoabsensi/infrastructure/services/theme_service.dart';
import 'package:geoabsensi/presentation/Home/controllers/home.controller.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../infrastructure/theme/Sizing.dart';
import '../../../infrastructure/theme/color_scheme.dart';
import '../../../infrastructure/theme/text_style.dart';

class FloatingActionButtonLayout {
  FloatingActionButtonLayout();

  var homeController = Get.find<HomeController>();

  var themeService = Get.find<ThemeService>();

  Widget getFloatingActionButton() {
    return Obx(
        () => Skeletonizer(
          enabled: homeController.showAttendanceButtonSkeleton.value,
          child: GestureDetector(
          onTap: () {
            homeController.startAttendance();
          },
          child: Container(

            margin: EdgeInsets.symmetric(horizontal: Sizing.w16px, vertical: Sizing.h8px),
            decoration: BoxDecoration(
                color: homeController.attendanceButtonColor.value,
                borderRadius: BorderRadius.circular(Sizing.r16px)),
            padding: EdgeInsets.all(Sizing.a16px),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.login,
                  color: AppColors.white,
                ),
                SizedBox(
                  width: Sizing.w8px,
                ),
                Text(
                  homeController.attendanceString.value,
                  style:
                      AppTextStyles.titleMediumBold.copyWith(color: themeService.getDefaultThemeData()!.colorScheme.onPrimaryContainer),
                )
              ],
            ),
          ),
                ),
        ),
    );
  }
}
