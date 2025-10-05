import 'package:flutter/material.dart';
import 'package:geoabsensi/infrastructure/theme/sizing.dart';
import 'package:geoabsensi/infrastructure/services/permission_service.dart';
import 'package:geoabsensi/infrastructure/services/theme_service.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';
import 'package:geoabsensi/presentation/Home/CurrentDate/controllers/current_date.controller.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

class BodyLayout extends StatefulWidget {
  const BodyLayout({super.key});

  @override
  State<BodyLayout> createState() => _BodyLayoutState();
}

class _BodyLayoutState extends State<BodyLayout> {
  var currentDateController = Get.find<CurrentDateController>();
  var themeService = Get.find<ThemeService>();
  var permissionService = Get.find<PermissionService>();

  @override
  void initState() {
    Future.delayed(Duration.zero, () {
      themeService.defaultThemeData.listen((p0) {
        if (mounted) {
          setState(() {});
        }
      });
    });

    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Skeletonizer(
        enabled: currentDateController.show.value,
        child: Container(
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Sizing.a16px),
              border: Border.all(
                  color: themeService.getDefaultThemeData()!.colorScheme.secondary,
                  width: Sizing.w2px)),
          padding: EdgeInsets.all(Sizing.a12px),
          child: Row(
            children: [
              Icon(Icons.date_range),
              SizedBox(
                width: Sizing.w8px,
              ),
              Text(
                currentDateController.dayDateMonth.value,
                style: AppTextStyles.titleSmallBold.copyWith(
                    color:
                        themeService.getDefaultThemeData()!.colorScheme.secondary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
