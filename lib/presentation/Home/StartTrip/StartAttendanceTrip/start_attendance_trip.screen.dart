import 'package:flutter/material.dart';
import 'package:geoabsensi/presentation/Home/StartTrip/StartAttendanceTrip/layouts/AppBarLayout.dart';
import 'package:geoabsensi/presentation/Home/StartTrip/StartAttendanceTrip/layouts/BodyLayout.dart';

import 'package:get/get.dart';

import 'controllers/start_attendance_trip.controller.dart';

class StartAttendanceTripScreen extends GetView<StartAttendanceTripController> {
   StartAttendanceTripScreen({super.key});

   var startAttendanceTripController = Get.put(StartAttendanceTripController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarLayout(),
      body: BodyLayout(),
    );
  }
}
