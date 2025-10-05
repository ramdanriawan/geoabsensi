import 'package:geoabsensi/presentation/Home/StartOffDay/controllers/start_off_day.controller.dart';
import 'package:get/get.dart';


class StartOffDayControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StartOffDayController>(
      () => StartOffDayController(),
    );
  }
}
