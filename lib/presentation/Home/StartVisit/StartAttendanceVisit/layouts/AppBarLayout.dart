import 'package:flutter/material.dart';
import 'package:geoabsensi/infrastructure/theme/sizing.dart';
import 'package:geoabsensi/infrastructure/services/theme_service.dart';
import 'package:get/get.dart';

abstract class AppBarLayoutAbstract extends PreferredSizeWidget {}

class AppBarLayout extends StatefulWidget implements AppBarLayoutAbstract {
  const AppBarLayout({super.key});

  @override
  State<AppBarLayout> createState() => _AppBarLayoutState();

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(Sizing.h60px);
}

class _AppBarLayoutState extends State<AppBarLayout> {
  var themeService = Get.find<ThemeService>();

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
    return AppBar(
      title: Text("start_visit_attendance".tr),
      centerTitle: true,
      actions: [],
    );
  }
}
