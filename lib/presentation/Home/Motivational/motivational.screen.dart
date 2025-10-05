import 'package:flutter/material.dart';
import 'package:geoabsensi/presentation/Home/Motivational/layouts/BodyLayout.dart';

import 'package:get/get.dart';

import 'controllers/motivational.controller.dart';

class MotivationalScreen extends GetView<MotivationalController> {
  MotivationalScreen({super.key});

  var motivationalController = Get.put(MotivationalController());

  @override
  Widget build(BuildContext context) {
    return Container(
      child: BodyLayout(),
    );
  }
}
