import 'package:get/get.dart';

import '../../../../presentation/Home/CurrentDate/controllers/current_date.controller.dart';

class CurrentDateControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CurrentDateController>(
      () => CurrentDateController(),
    );
  }
}
