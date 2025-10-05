import 'package:flutter/material.dart';
import 'package:geoabsensi/presentation/Home/EndBreakTime/layouts/AppBarLayout.dart';
import 'package:geoabsensi/presentation/Home/EndBreakTime/layouts/BodyLayout.dart';

import 'package:get/get.dart';

import 'controllers/end_break_time.controller.dart';

class EndBreakTimeScreen extends GetView<EndBreakTimeController> {
   EndBreakTimeScreen({super.key});

   var endBreakController = Get.put(EndBreakTimeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarLayout(),
      body: BodyLayout(),
    );
  }
}
