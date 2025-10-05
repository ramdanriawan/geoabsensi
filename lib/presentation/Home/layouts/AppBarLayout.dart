import 'package:flutter/material.dart';
import 'package:geoabsensi/infrastructure/theme/sizing.dart';
import 'package:geoabsensi/infrastructure/services/theme_service.dart';
import 'package:geoabsensi/presentation/Home/setting/setting.screen.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

abstract class AppBarLayoutAbstract extends PreferredSizeWidget {}

class AppBarLayout extends StatefulWidget implements AppBarLayoutAbstract {
  const   AppBarLayout({super.key});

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
      title: null,
      centerTitle: true,
      actions: [
        IconButton(
          onPressed: () {
            Get.to(const SettingScreen());
          },
          icon: const Icon(
            FontAwesomeIcons.gear,
            applyTextScaling: true,
          ),
        ),
        SizedBox(
          width: Sizing.w10px,
        )
      ],


    );
  }
}
