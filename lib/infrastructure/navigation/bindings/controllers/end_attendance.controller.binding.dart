import 'package:get/get.dart';

import '../../../../presentation/Home/EndAttendance/controllers/end_attendance.controller.dart';

class EndAttendanceControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EndAttendanceController>(
      () => EndAttendanceController(),
    );
  }
}
