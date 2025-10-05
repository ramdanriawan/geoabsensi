import 'package:get/get.dart';

import '../../../../presentation/Home/Motivational/controllers/motivational.controller.dart';

class MotivationalControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MotivationalController>(
      () => MotivationalController(),
    );
  }
}
