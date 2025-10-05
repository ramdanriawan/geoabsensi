import 'package:get/get.dart';

import '../../../../presentation/Home/EndBreakTime/controllers/end_break_time.controller.dart';

class EndBreakTimeControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EndBreakTimeController>(
      () => EndBreakTimeController(),
    );
  }
}
