import 'package:get/get.dart';

import '../../../../presentation/Home/StartTrip/StartAttendanceTrip/controllers/start_attendance_trip.controller.dart';

class StartAttendanceTripControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StartAttendanceTripController>(
      () => StartAttendanceTripController(),
    );
  }
}
