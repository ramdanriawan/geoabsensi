import 'package:flutter/material.dart';
import 'package:geoabsensi/infrastructure/services/theme_service.dart';
import 'package:geoabsensi/infrastructure/theme/Sizing.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart'
    show AppColors;
import 'package:geoabsensi/infrastructure/theme/text_style.dart'
    show AppTextStyles;
import 'package:get/get.dart';

class FloatingActionButtonLayout {
  FloatingActionButtonLayout();

  var themeService = Get.find<ThemeService>();

  Widget getFloatingActionButton() {
    return Container(
      margin:
          EdgeInsets.symmetric(horizontal: Sizing.w16px, vertical: Sizing.h8px),
      decoration: BoxDecoration(
          color: AppColors.primaryTheme,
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
            "Presensi Masuk",
            style:
                AppTextStyles.titleMediumBold.copyWith(color: AppColors.white),
          )
        ],
      ),
    );
  }
}
