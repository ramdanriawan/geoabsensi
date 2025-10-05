import 'package:geoabsensi/app/data/remote/models/attendance/attendance_model.dart';
import 'package:geoabsensi/infrastructure/dal/services/AttendanceService.dart';
import 'package:geoabsensi/infrastructure/dal/services/OffDayService.dart';
import 'package:geoabsensi/infrastructure/navigation/routes.dart';
import 'package:geoabsensi/infrastructure/services/geolocator_service.dart';
import 'package:geoabsensi/infrastructure/services/permission_service.dart';
import 'package:geoabsensi/infrastructure/services/theme_service.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart';
import 'package:get/get.dart';

import 'package:flutter/material.dart';
import 'package:geoabsensi/core/helpers/util.dart';

class HomeController extends GetxController {
  // service
  var permissionService = Get.find<PermissionService>();
  var geolocatorService = Get.find<GeolocatorService>();
  var themeService = Get.find<ThemeService>();

  // attendance
  late RxString attendanceString;
  late Rx<Color> attendanceButtonColor;
  late RxBool canAttendanceButtonClicked;
  late RxBool showAttendanceButtonSkeleton;
  late Rx<Attendance?> attendance;
  var attendanceService = Get.find<AttendanceService>();
  var offDayService = Get.find<OffDayService>();

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    // initializazi
    attendanceString = "attendance_checking".tr.obs;
    attendanceButtonColor = AppColors.grey.obs;
    canAttendanceButtonClicked = false.obs;
    showAttendanceButtonSkeleton = true.obs;
    attendance = Rx<Attendance?>(null);
    attendance.value = attendanceService.attendance.value;

    attendanceChecking();
    attendanceService.attendance.listen((newAttendance) {
      attendance.value = newAttendance;

      attendanceChecking();
    });


    // kalau lagi cuti menunya g aktif
    offDayService.offDay.listen((newValue) {
      if (newValue!.isOnOffDay!) {
        setAttendanceButtonDefaultAttribute();
      }
    });

    offDayService.getLastUpdate();
  }

  setAttendanceButtonDefaultAttribute() {
    // set default value
    attendanceString.value = "attendance_checking".tr;
    attendanceButtonColor.value = AppColors.grey;
    canAttendanceButtonClicked.value = false;
    showAttendanceButtonSkeleton.value = true;
  }

  void startAttendance() async {
    if (!canAttendanceButtonClicked.value) {
      util.showToast("attendance_checking".tr);

      return;
    }

    // kalau dia sudah absensi hadir dan pulang, jadi g bisa absen lagi
    //
    if (attendance.value?.isCanAttendance == false) {
      util.showToast("cannot_attendance".tr);

      return;
    }

    // kalau belum di radius maka g bisa presensi
    if (await geolocatorService.distanceTooFar()) {
      util.showToast("distance_too_far".tr);

      return;
    }

    // kalau udah checkin maka endAttendance akan aktif
    if (attendance.value != null) {
      if (attendance.value!.isCheckIn!) {
        enableCheckoutButton();

        Get.toNamed(Routes.END_ATTENDANCE);

        return;
      }
    }

    //
    Get.toNamed(Routes.START_ATTENDANCE);
  }

  // kalau dia udah absen maka yang lain akan dicek
  attendanceChecking() async {
    setAttendanceButtonDefaultAttribute();

    // kalau dia belum absen
    if (attendance.value == null) {
      enableCheckInButton();
    }

    // kalau dia udah absen datang maka dia bisa check ini dan akses menu lain
    else if (attendance.value!.isCanCheckOut!) {
      enableCheckoutButton();
    }

    // kalau dia udah absen pulang
    // dia ga boleh checkk ini lagi apalagi klik menu lain
    else if (attendance.value!.isCheckOut!) {
      disableCheckOutButton();
    }
  }

  void disableCheckOutButton() {
    attendanceString.value = "attendance_done".tr;
    attendanceButtonColor.value = AppColors.grey;

    showAttendanceButtonSkeleton.value = false;
    canAttendanceButtonClicked.value = true;

    attendanceString.refresh();
    attendanceButtonColor.refresh();

    showAttendanceButtonSkeleton.refresh();
    canAttendanceButtonClicked.refresh();
  }

  void enableCheckInButton() {
    attendanceString.value = "start_attendance".tr;
    attendanceButtonColor.value = AppColors.primaryTheme;

    showAttendanceButtonSkeleton.value = false;
    canAttendanceButtonClicked.value = true;

    attendanceString.refresh();
    attendanceButtonColor.refresh();

    showAttendanceButtonSkeleton.refresh();
    canAttendanceButtonClicked.refresh();
  }

//
  void enableCheckoutButton() {
    attendanceString.value = "end_attendance".tr;
    attendanceButtonColor.value = AppColors.red;

    showAttendanceButtonSkeleton.value = false;
    canAttendanceButtonClicked.value = true;

    attendanceString.refresh();
    attendanceButtonColor.refresh();

    showAttendanceButtonSkeleton.refresh();
    canAttendanceButtonClicked.refresh();
  }
}
