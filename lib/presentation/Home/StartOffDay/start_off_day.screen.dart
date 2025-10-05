import 'package:flutter/material.dart';
import 'package:geoabsensi/presentation/Home/StartOffDay/layouts/AppBarLayout.dart';
import 'package:geoabsensi/presentation/Home/StartOffDay/layouts/BodyLayout.dart';

import 'package:get/get.dart';

import 'controllers/start_off_day.controller.dart';

class StartOffDayScreen extends GetView<StartOffDayController> {
   StartOffDayScreen({super.key});

   var startOffDayController = Get.put(StartOffDayController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarLayout(),
      body: BodyLayout(),
    );
  }
}
