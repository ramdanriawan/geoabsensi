import 'package:flutter/material.dart';
import 'package:geoabsensi/presentation/Home/StartAttendance/layouts/AppBarLayout.dart';
import 'package:geoabsensi/presentation/Home/StartAttendance/layouts/BodyLayout.dart';

import 'package:get/get.dart';

import 'controllers/start_attendance.controller.dart';

class StartAttendanceScreen extends GetView<StartAttendanceController> {
   StartAttendanceScreen({super.key});

   var startAttendanceController = Get.put(StartAttendanceController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarLayout(),
      body: BodyLayout(),
    );
  }
}
