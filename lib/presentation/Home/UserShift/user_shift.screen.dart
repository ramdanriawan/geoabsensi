import 'package:flutter/material.dart';
import 'package:geoabsensi/presentation/Home/UserShift/layouts/BodyLayout.dart';

import 'package:get/get.dart';

import 'controllers/user_shift.controller.dart';

class UserShiftScreen extends GetView<UserShiftController> {
  const UserShiftScreen({super.key});
  @override
  Widget build(BuildContext context) {
      return BodyLayout();
  }
}
