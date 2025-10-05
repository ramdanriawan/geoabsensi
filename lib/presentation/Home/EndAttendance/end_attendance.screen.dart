import 'package:flutter/material.dart';
import 'package:geoabsensi/presentation/Home/EndAttendance/layouts/AppBarLayout.dart';
import 'package:geoabsensi/presentation/Home/EndAttendance/layouts/BodyLayout.dart';

import 'package:get/get.dart';

import 'controllers/end_attendance.controller.dart';

class EndAttendanceScreen extends GetView<EndAttendanceController> {
   EndAttendanceScreen({super.key});

   var endAttendanceController = Get.put(EndAttendanceController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarLayout(),
      body: BodyLayout(),
    );
  }
}
