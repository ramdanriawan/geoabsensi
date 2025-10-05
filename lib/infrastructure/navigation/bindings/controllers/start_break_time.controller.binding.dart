import 'package:get/get.dart';

import '../../../../presentation/Home/StartBreakTime/controllers/start_break_time.controller.dart';

class StartBreakTimeControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StartBreakTimeController>(
      () => StartBreakTimeController(),
    );
  }
}
