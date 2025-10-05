import 'package:get/get.dart';

import '../../../../presentation/Home/Menu/Trip/controllers/trip.controller.dart';

class TripControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TripController>(
      () => TripController(),
    );
  }
}
