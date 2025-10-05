import 'package:get/get.dart';

import '../../../../presentation/Home/StartAttendance/controllers/start_attendance.controller.dart';

class StartAttendanceControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StartAttendanceController>(
      () => StartAttendanceController(),
    );
  }
}
