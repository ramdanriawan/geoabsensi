import 'package:geoabsensi/presentation/Home/setting/controllers/setting.controller.dart';
import 'package:get/get.dart';


class SettingControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SettingController>(
      () => SettingController(),
    );
  }
}
