import 'package:flutter/material.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart';
import 'package:geoabsensi/infrastructure/theme/sizing.dart';
import 'package:geoabsensi/infrastructure/services/permission_service.dart';
import 'package:geoabsensi/infrastructure/services/theme_service.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';
import 'package:geoabsensi/presentation/Home/UserShift/controllers/user_shift.controller.dart';
import 'package:geoabsensi/presentation/Home/controllers/home.controller.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

class BodyLayout extends StatefulWidget {
  const BodyLayout({super.key});

  @override
  State<BodyLayout> createState() => _BodyLayoutState();
}

class _BodyLayoutState extends State<BodyLayout> {
  var homeController = Get.find<HomeController>();
  var themeService = Get.find<ThemeService>();
  var permissionService = Get.find<PermissionService>();
  var userShiftController = Get.put(UserShiftController());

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
        enabled: userShiftController.show.value,
        child: Card(
          elevation: 4,
          child: Container(
            padding: EdgeInsets.all(Sizing.a8px),
            child: Column(
              children: [
                Text(
                  "${"your_shift".tr}: ${userShiftController.shiftName.value}",
                  style: AppTextStyles.titleLargeBold.copyWith(
                      color: themeService
                          .getDefaultThemeData()!
                          .colorScheme
                          .secondary),
                ),
                SizedBox(
                  height: Sizing.h8px,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.login),
                    SizedBox(
                      width: Sizing.w8px,
                    ),
                    Text(
                      userShiftController.startHourMinuteString.value,
                      style: AppTextStyles.headlineSmallBold,
                    ),
                    SizedBox(
                      width: Sizing.w20px,
                    ),
                    Icon(
                      Icons.more_horiz,
                      color: AppColors.grey,
                      size: Sizing.a36px,
                    ),
                    SizedBox(
                      width: Sizing.w20px,
                    ),
                    Text(
                      userShiftController.endHourMinuteString.value,
                      style: AppTextStyles.headlineSmallBold,
                    ),
                    SizedBox(
                      width: Sizing.w8px,
                    ),
                    Icon(Icons.logout),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
