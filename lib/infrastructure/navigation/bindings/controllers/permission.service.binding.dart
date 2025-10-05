import 'package:geoabsensi/infrastructure/services/permission_service.dart';
import 'package:get/get.dart';


class PermissionServiceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PermissionService>(
      () => PermissionService(),
    );
  }
}
