import 'package:get/get.dart';

import '../../../../presentation/Home/StartVisit/StartAttendanceVisit/controllers/start_attendance_visit.controller.dart';

class StartAttendanceVisitControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StartAttendanceVisitController>(
      () => StartAttendanceVisitController(),
    );
  }
}
