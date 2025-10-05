import 'package:flutter/material.dart';
import 'package:geoabsensi/infrastructure/services/permission_service.dart';
import 'package:geoabsensi/infrastructure/services/theme_service.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';
import 'package:geoabsensi/presentation/Home/Motivational/controllers/motivational.controller.dart';
import 'package:get/get.dart';
import 'package:responsive_screen_utils/responsive_screen_utils.dart';
import 'package:skeletonizer/skeletonizer.dart';

class BodyLayout extends StatefulWidget {
  const BodyLayout({super.key});

  @override
  State<BodyLayout> createState() => _BodyLayoutState();
}

class _BodyLayoutState extends State<BodyLayout> {
  var motivationalController = Get.find<MotivationalController>();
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
    enabled: motivationalController.show.value,
    child: SizedBox(
        width: 240.0.w,
        child: Text(
          motivationalController.lastMotivation.value,
          style: AppTextStyles.bodyLargeRegular,
        )),
          ),
        );
  }
}
