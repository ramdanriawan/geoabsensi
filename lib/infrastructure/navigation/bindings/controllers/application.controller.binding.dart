import 'package:get/get.dart';

import '../../../../presentation/Application/controllers/application.controller.dart';

class ApplicationControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ApplicationController>(
      () => ApplicationController(),
    );
  }
}
