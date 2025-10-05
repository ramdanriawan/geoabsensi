
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart';

class CustomContainer {
  static Container primaryPadding10({Widget? widget}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: AppColors.primaryTheme,
      ),
      padding: EdgeInsets.all(10),
      child: widget,
    );
  }

  static Container primaryPadding20({Widget? widget}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: AppColors.primaryTheme,
      ),
      padding: EdgeInsets.all(20),
      child: widget,
    );
  }

  static Container whitePadding20({Widget? widget}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: AppColors.white,
      ),
      padding: EdgeInsets.all(20),
      child: widget,
    );
  }

  static Container whitePadding20Height75View({Widget? widget}) {
    return Container(
      width: double.infinity,
      height: MediaQuery.of(Get.context!).size.height * 0.75,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: AppColors.white,
      ),
      padding: EdgeInsets.all(20),
      child: widget,
    );
  }

  static Container greyShade100Padding10({Widget? widget}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: AppColors.grey.shade100,
      ),
      padding: EdgeInsets.all(10),
      child: widget,
    );
  }

  static Container greyShade100Padding5({Widget? widget}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: AppColors.grey.shade100,
      ),
      padding: EdgeInsets.all(5),
      child: widget,
    );
  }

  static Container greyShade100PaddingMarginBottom10({Widget? widget}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: AppColors.grey.shade100,
      ),
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.only(bottom: 10),
      child: widget,
    );
  }

  static Container greyShade100Padding20({Widget? widget}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: AppColors.grey.shade100,
      ),
      padding: EdgeInsets.all(20),
      child: widget,
    );
  }

  static Container greyShade100Padding0({Widget? widget}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: AppColors.grey.shade100,
      ),
      padding: EdgeInsets.all(0),
      child: widget,
    );
  }
}
