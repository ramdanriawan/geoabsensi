import 'package:flutter/material.dart';
import 'package:geoabsensi/infrastructure/theme/sizing.dart';
import 'package:geoabsensi/infrastructure/services/theme_service.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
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
    return Scaffold(
        appBar: AppBar(
          elevation: 0,
          backgroundColor:
              themeService.getDefaultThemeData()!.scaffoldBackgroundColor,
        ),
        backgroundColor:
            themeService.getDefaultThemeData()!.scaffoldBackgroundColor,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Container(
                  decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(Sizing.r24px)),
                  width: Sizing.w130px,
                  height: Sizing.h130px,
                  child: Image.asset(
                    "assets/logo.png",
                    fit: BoxFit.cover,
                  )),
            ),
          ],
        ));
  }
}
