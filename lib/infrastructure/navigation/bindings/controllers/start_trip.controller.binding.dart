import 'package:get/get.dart';

import '../../../../presentation/Home/StartTrip/controllers/start_trip.controller.dart';

class StartTripControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StartTripController>(
      () => StartTripController(),
    );
  }
}
