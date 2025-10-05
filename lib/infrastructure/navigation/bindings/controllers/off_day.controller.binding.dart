import 'package:geoabsensi/presentation/Home/Menu/OffDay/controllers/off_day.controller.dart';
import 'package:get/get.dart';


class OffDayControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OffDayController>(
      () => OffDayController(),
    );
  }
}
