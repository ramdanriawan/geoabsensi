import 'package:get/get.dart';

import '../../../../presentation/Home/StartVisit/controllers/start_visit.controller.dart';

class StartVisitControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StartVisitController>(
      () => StartVisitController(),
    );
  }
}
