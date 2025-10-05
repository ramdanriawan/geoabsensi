import 'dart:io';

import 'package:geoabsensi/core/helpers/util.dart';
import 'package:geoabsensi/infrastructure/dal/services/AttendanceService.dart';
import 'package:geoabsensi/infrastructure/services/application_service.dart';
import 'package:geoabsensi/infrastructure/services/geolocator_service.dart';
import 'package:geoabsensi/presentation/Home/controllers/home.controller.dart';
import 'package:get/get.dart';

class StartAttendanceVisitController extends GetxController {
  //TODO: Implement StartAttendanceVisitController
  var homeController = Get.find<HomeController>();
  var geolocatorService = Get.find<GeolocatorService>();
  var applicationService = Get.find<ApplicationService>();
  var attendanceVisitService = Get.find<AttendanceService>();

  Rx<File?> picture = Rx<File?>(null);

  void save() {
    if (picture.value == null) {
      util.showToast("image_required".tr);

      return;
    }

    Get.close(0);
  }
}
