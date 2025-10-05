import 'package:geoabsensi/presentation/Home/UserShift/controllers/user_shift.controller.dart';
import 'package:get/get.dart';


class UserShiftControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UserShiftController>(
      () => UserShiftController(),
    );
  }
}
