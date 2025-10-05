import 'package:flutter/material.dart';
import 'package:geoabsensi/presentation/Home/StartBreakTime/layouts/AppBarLayout.dart';
import 'package:geoabsensi/presentation/Home/StartBreakTime/layouts/BodyLayout.dart';

import 'package:get/get.dart';

import 'controllers/start_break_time.controller.dart';

class StartBreakTimeScreen extends GetView<StartBreakTimeController> {
   StartBreakTimeScreen({super.key});

   var startBreakController = Get.put(StartBreakTimeController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarLayout(),
      body: BodyLayout(),
    );
  }
}
