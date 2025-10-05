import 'package:get/get.dart';

import '../../../../presentation/Home/Menu/OverTime/controllers/over_time.controller.dart';

class OverTimeControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OverTimeController>(
      () => OverTimeController(),
    );
  }
}
