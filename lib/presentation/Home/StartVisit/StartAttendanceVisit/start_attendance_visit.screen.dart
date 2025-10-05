import 'package:flutter/material.dart';
import 'package:geoabsensi/presentation/Home/StartVisit/StartAttendanceVisit/layouts/AppBarLayout.dart';
import 'package:geoabsensi/presentation/Home/StartVisit/StartAttendanceVisit/layouts/BodyLayout.dart';

import 'package:get/get.dart';

import 'controllers/start_attendance_visit.controller.dart';

class StartAttendanceVisitScreen extends GetView<StartAttendanceVisitController> {
   StartAttendanceVisitScreen({super.key});

   var startAttendanceVisitController = Get.put(StartAttendanceVisitController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarLayout(),
      body: BodyLayout(),
    );
  }
}
