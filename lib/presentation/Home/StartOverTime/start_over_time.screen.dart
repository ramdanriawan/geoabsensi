import 'package:flutter/material.dart';
import 'package:geoabsensi/presentation/Home/StartOverTime/layouts/AppBarLayout.dart';
import 'package:geoabsensi/presentation/Home/StartOverTime/layouts/BodyLayout.dart';

import 'package:get/get.dart';

import 'controllers/start_over_time.controller.dart';

class StartOverTimeScreen extends GetView<StartOverTimeController> {
   StartOverTimeScreen({super.key});

   var startOverController = Get.put(StartOverTimeController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarLayout(),
      body: BodyLayout(),
    );
  }
}
