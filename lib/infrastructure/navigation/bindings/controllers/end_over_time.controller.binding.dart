import 'package:get/get.dart';

import '../../../../presentation/Home/EndOverTime/controllers/end_over_time.controller.dart';

class EndOverTimeControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EndOverTimeController>(
      () => EndOverTimeController(),
    );
  }
}
