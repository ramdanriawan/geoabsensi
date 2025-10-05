import 'package:get/get.dart';

import '../../../../presentation/Home/EndTrip/controllers/end_trip.controller.dart';

class EndTripControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EndTripController>(
      () => EndTripController(),
    );
  }
}
