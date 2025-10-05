import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geoabsensi/infrastructure/services/locale_service.dart';
import 'package:geoabsensi/infrastructure/services/permission_service.dart';
import 'package:geoabsensi/presentation/screens.dart';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:jiffy/jiffy.dart';

import 'infrastructure/services/theme_service.dart';
import 'generated/locales.g.dart';
import 'infrastructure/navigation/navigation.dart';
import 'infrastructure/navigation/routes.dart';
import 'package:responsive_screen_utils/responsive_screen_utils.dart';

import 'infrastructure/services/user_service.dart';

void main() async {
  var initialRoute = await Routes.initialRoute;

  // dependency initialization
  await GetStorage.init();

  // service initialization
  Get.put(ThemeService());
  Get.put(LocaleService());
  Get.put(PermissionService());

  runApp(Main(initialRoute));
}

class Main extends StatefulWidget {
  final String initialRoute;

  const Main(this.initialRoute, {super.key});

  @override
  State<Main> createState() => _MainState();
}

class _MainState extends State<Main> {
  var themeService = Get.find<ThemeService>();
  var localeService = Get.find<LocaleService>();

  bool _initialized = false;

  @override
  void initState() {
    super.initState();

    // Jalankan hanya sekali saat aplikasi dimulai
    _initApp();
  }

  Future<void> _initApp() async {
    await Future.delayed(const Duration(seconds: 2)); // simulasi splash
    UserService.initialDefaultServiceForApp();
    UserService.initialServiceForUserLoggedIn();

    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
        overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom]);

    Jiffy.setLocale(
        localeService.getCurrentLocale().languageCode.split("_")[0]);

    // Setelah inisialisasi, tampilkan halaman utama
    setState(() {
      _initialized = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    double designWidth = 420;
    double designHeight = 934;

    return FutureBuilder(
        future: Future.delayed(Duration(seconds: 2)),
        builder: (async, data) {
          if (data.connectionState != ConnectionState.done) {
            return MaterialApp(
                home: ResponsiveScreenUtilInit(
                    designSize: Size(designWidth, designHeight),
                    allowFontScaling: true,
                    child: SplashScreen()));
          } else {
            return ResponsiveScreenUtilInit(
              designSize: Size(designWidth, designHeight),
              allowFontScaling: true,
              child: Obx(
                () => GetMaterialApp(
                  initialRoute: widget.initialRoute,
                  getPages: Nav.routes,
                  translationsKeys: AppTranslation.translations,
                  defaultTransition: Transition.noTransition,
                  locale: localeService.getCurrentLocale(),
                  fallbackLocale: localeService.getDefaultLocale(),
                  theme: themeService.getDefaultThemeData(),
                  debugShowCheckedModeBanner: false,
                ),
              ),
            );
          }
        });

    // return ResponsiveScreenUtilInit(
    //   designSize: Size(designWidth, designHeight),
    //   allowFontScaling: true,
    //   child: _initialized
    //       ? Obx(
    //           () => GetMaterialApp(
    //             initialRoute: widget.initialRoute,
    //             getPages: Nav.routes,
    //             translationsKeys: AppTranslation.translations,
    //             defaultTransition: Transition.noTransition,
    //             locale: localeService.getCurrentLocale(),
    //             fallbackLocale: localeService.getDefaultLocale(),
    //             theme: themeService.getDefaultThemeData(),
    //             debugShowCheckedModeBanner: false,
    //           ),
    //         )
    //       : const MaterialApp(home: SplashScreen()),
    // );
  }
}
