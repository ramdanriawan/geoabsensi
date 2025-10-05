import 'package:get/get.dart';

import '../../../../presentation/Home/StartOverTime/controllers/start_over_time.controller.dart';

class StartOverTimeControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StartOverTimeController>(
      () => StartOverTimeController(),
    );
  }
}
