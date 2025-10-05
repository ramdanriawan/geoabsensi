import 'package:flutter/material.dart';
import 'package:geoabsensi/presentation/Home/StartVisit/controllers/start_visit.controller.dart';
import 'package:geoabsensi/presentation/Home/StartVisit/layouts/AppBarLayout.dart';
import 'package:geoabsensi/presentation/Home/StartVisit/layouts/BodyLayout.dart';

import 'package:get/get.dart';

class StartVisitScreen extends GetView<StartVisitController> {
   StartVisitScreen({super.key});

   var startVisitController = Get.put(StartVisitController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarLayout(),
      body: BodyLayout(),
    );
  }
}
//