import 'package:flutter/material.dart';
import 'package:geoabsensi/presentation/Home/StartTrip/controllers/start_trip.controller.dart';
import 'package:geoabsensi/presentation/Home/StartTrip/layouts/AppBarLayout.dart';
import 'package:geoabsensi/presentation/Home/StartTrip/layouts/BodyLayout.dart';

import 'package:get/get.dart';

class StartTripScreen extends GetView<StartTripController> {
   StartTripScreen({super.key});

   var startTripController = Get.put(StartTripController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarLayout(),
      body: BodyLayout(),
    );
  }
}
