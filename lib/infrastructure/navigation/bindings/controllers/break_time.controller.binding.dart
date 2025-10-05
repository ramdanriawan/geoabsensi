import 'package:get/get.dart';

import '../../../../presentation/Home/Menu/BreakTime/controllers/break_time.controller.dart';

class BreakTimeControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BreakTimeController>(
      () => BreakTimeController(),
    );
  }
}
