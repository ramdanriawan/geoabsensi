import 'package:flutter/material.dart';
import 'package:geoabsensi/presentation/Home/Menu/BreakTime/controllers/break_time.controller.dart';
import 'package:geoabsensi/presentation/Home/Menu/OffDay/controllers/off_day.controller.dart';
import 'package:geoabsensi/presentation/Home/Menu/OverTime/controllers/over_time.controller.dart';
import 'package:geoabsensi/presentation/Home/Menu/Trip/controllers/trip.controller.dart';
import 'package:geoabsensi/presentation/Home/Menu/Visit/controllers/visit.controller.dart';
import 'package:geoabsensi/presentation/Home/controllers/home.controller.dart';
import 'package:geoabsensi/presentation/Home/layouts/BodyLayout.dart';
import 'package:get/get.dart';

import '../../infrastructure/services/theme_service.dart';
import 'layouts/AppBarLayout.dart';
import 'layouts/FloatingActionButtonLayout.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var homeController = Get.put(HomeController());
  var breakTimeController = Get.put(BreakTimeController());
  var overTimeController = Get.put(OverTimeController());
  var offDayController = Get.put(OffDayController());
  var tripController = Get.put(TripController());
  var visitController = Get.put(VisitController());
  var themeService = Get.find<ThemeService>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    Future.delayed(Duration.zero, () {
      themeService.defaultThemeData.listen((p0) {
        if(mounted) {

        setState(() {});
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarLayout(),
      body: BodyLayout(),
      floatingActionButton:
          FloatingActionButtonLayout().getFloatingActionButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
