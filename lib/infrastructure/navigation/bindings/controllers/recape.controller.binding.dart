import 'package:get/get.dart';

import '../../../../presentation/Recape/controllers/recape.controller.dart';

class RecapeControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RecapeController>(
      () => RecapeController(),
    );
  }
}
