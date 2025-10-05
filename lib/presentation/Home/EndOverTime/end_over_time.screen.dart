import 'package:flutter/material.dart';
import 'package:geoabsensi/presentation/Home/EndOverTime/layouts/AppBarLayout.dart';
import 'package:geoabsensi/presentation/Home/EndOverTime/layouts/BodyLayout.dart';

import 'package:get/get.dart';

import 'controllers/end_over_time.controller.dart';

class EndOverTimeScreen extends GetView<EndOverTimeController> {
   EndOverTimeScreen({super.key});

   var endOverController = Get.put(EndOverTimeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarLayout(),
      body: BodyLayout(),
    );
  }
}
