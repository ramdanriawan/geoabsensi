import 'package:flutter/material.dart';
import 'package:geoabsensi/presentation/Home/CurrentDate/layouts/BodyLayout.dart';

import 'package:get/get.dart';

import 'controllers/current_date.controller.dart';

class CurrentDateScreen extends GetView<CurrentDateController> {
  CurrentDateScreen({super.key});

  var currentDateController = Get.put(CurrentDateController());

  @override
  Widget build(BuildContext context) {
    return BodyLayout();
  }
}