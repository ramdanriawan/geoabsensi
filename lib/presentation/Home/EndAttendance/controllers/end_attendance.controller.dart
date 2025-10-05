import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:geoabsensi/app/data/remote/models/attendance/attendance_model.dart';
import 'package:geoabsensi/app/data/remote/models/attendance/dtos/attendance_end_dto.dart';
import 'package:geoabsensi/app/data/remote/models/attendance/providers/attendance_provider.dart';
import 'package:geoabsensi/core/helpers/util.dart';
import 'package:geoabsensi/core/widgets/CustomLoadingOverFlayDialog.dart';
import 'package:geoabsensi/infrastructure/dal/services/AttendanceService.dart';
import 'package:geoabsensi/infrastructure/services/application_service.dart';
import 'package:geoabsensi/infrastructure/services/geolocator_service.dart';
import 'package:geoabsensi/presentation/Home/controllers/home.controller.dart';
import 'package:get/get.dart';

class EndAttendanceController extends GetxController {
  //TODO: Implement EndAttendanceController
  var homeController = Get.find<HomeController>();
  var geolocatorService = Get.find<GeolocatorService>();
  var applicationService = Get.find<ApplicationService>();
  var attendanceService = Get.find<AttendanceService>();

  Rx<File?> picture = Rx<File?>(null);

  void endAttendance() {
    util.showDialogOkCancel(Get.context!, "alert".tr, "end_attendance_now".tr,
        () async {
      Get.close(0);

      Future.delayed(Duration(milliseconds: 250), () async {
        if (picture.value == null) {
          util.showToast("image_required".tr);

          return;
        }

        await geolocatorService.getPosition();

        var attendanceStoreDto = AttendanceEndDto.fromJson({
          'lat': geolocatorService.lat.value,
          'lng': geolocatorService.lng.value,
        });

        picture.value = await util.testCompressAndGetFile(picture.value!);

        await Get.dialog(CustomLoadingOverFlaydialog<Attendance>(
          future: AttendanceProvider()
              .endAttendance(attendanceStoreDto, file: picture.value),
          onSuccess: (data) {
            util.showToast('success'.tr);

            // untuk attendance
            attendanceService.getLastUpdated();
            homeController.attendanceChecking();
          },
        ));

        Get.close(0);
      });
    });
  }
}
