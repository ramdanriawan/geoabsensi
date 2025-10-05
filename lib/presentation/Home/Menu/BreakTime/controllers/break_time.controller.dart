import 'package:flutter/animation.dart';
import 'package:geoabsensi/app/data/remote/models/attendance/attendance_model.dart';
import 'package:geoabsensi/app/data/remote/models/break_time/break_time_model.dart';
import 'package:geoabsensi/app/data/remote/models/break_time/providers/break_time_provider.dart';
import 'package:geoabsensi/core/helpers/util.dart';
import 'package:geoabsensi/infrastructure/dal/services/AttendanceService.dart';
import 'package:geoabsensi/infrastructure/dal/services/BreakTimeService.dart';
import 'package:geoabsensi/infrastructure/dal/services/OffDayService.dart';
import 'package:geoabsensi/infrastructure/navigation/routes.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart';
import 'package:get/get.dart';

class BreakTimeController extends GetxController {
  // break time
  late RxString breakTimeString;
  late Rx<Color> breakTimeButtonColor;
  late RxBool canBreakTimeButtonClicked;
  late RxBool showBreakTimeButtonSkeleton;

  late Rx<BreakTime?> breakTime;
  late Rx<Attendance?> attendance;

  late var breakTimeService = Get.find<BreakTimeService>();
  late var attendanceService = Get.find<AttendanceService>();
  late var offDayService = Get.find<OffDayService>();

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    // initializazi
    showBreakTimeButtonSkeleton = false.obs;
    canBreakTimeButtonClicked = false.obs;
    breakTimeString = "start_break_time".tr.obs;
    breakTimeButtonColor = AppColors.grey.shade400.obs;
    breakTime = Rx<BreakTime?>(null);
    attendance = Rx<Attendance?>(null);

    breakTime.value = breakTimeService.breakTime.value;

    breakTimeChecking();

    breakTimeService.breakTime.listen((newValue) {
      breakTime.value = newValue;

      breakTimeChecking();
    });

    attendance.value = attendanceService.attendance.value;

    attendanceService.attendance.listen((newValue) {
      attendance.value = newValue;

      breakTimeChecking();
    });

// kalau lagi cuti menunya g aktif
    Future.delayed(Duration(seconds: 1), () {
      offDayService.offDay.listen((newValue) {
        if (newValue!.isOnOffDay!) {
          setBreakTimeButtonDefaultAttribute();
        }
      });

      offDayService.getLastUpdate();
    });

    setBreakTimeButtonDefaultAttribute();
  }

  void setBreakTimeButtonDefaultAttribute() {
    // set default value
    showBreakTimeButtonSkeleton.value = false;
    canBreakTimeButtonClicked.value = false;
    breakTimeString.value = "start_break_time".tr;
    breakTimeButtonColor.value = AppColors.grey.shade400;

    breakTimeString.refresh();
    breakTimeButtonColor.refresh();
    showBreakTimeButtonSkeleton.refresh();
    breakTimeString.refresh();
  }

  // akan di cek kalo sudah melakukan absensi
  void breakTimeChecking() {
    setBreakTimeButtonDefaultAttribute();

    BreakTimeProvider().findOneByUserId().then((either) {
      either.fold((ifLeft) {
        // kalau belum absen
        if (attendance.value == null) {
          setBreakTimeButtonDefaultAttribute();
        }

        // kalau udah absen dia bisa break time
        else if (attendance.value!.canBreakTime!) {
          enableStartBreakTimeButton();
        } else if (!attendance.value!.canBreakTime!) {
          // selebihnya ga bisa mungkin aja ada error
          setBreakTimeButtonDefaultAttribute();
        } else {
          // selebihnya ga bisa mungkin aja ada error
          setBreakTimeButtonDefaultAttribute();

          util.showDialogOk(
              Get.context!, 'error'.tr, ifLeft.data!.getErrorsString());
        }
      }, (ifRight) {
        breakTime.value = ifRight.data!;

        // kalau dia belum break time
        if (!breakTime.value!.isStarted!) {
          enableStartBreakTimeButton();
        }

        // kalau dia udah break time
        else if (breakTime.value!.isCanEnd!) {
          enableEndBreakTimeButton();
        }

        // kalau dia udah absen pulang
        else if (breakTime.value!.isEnded!) {
          setBreakTimeButtonDefaultAttribute();
        }
      });
    });
  }

  void enableStartBreakTimeButton() {
    showBreakTimeButtonSkeleton.value = false;
    canBreakTimeButtonClicked.value = true;
    breakTimeString.value = "start_break_time".tr;
    breakTimeButtonColor.value = AppColors.primaryTheme.shade100;

    breakTimeString.refresh();
    breakTimeButtonColor.refresh();
    showBreakTimeButtonSkeleton.refresh();
    breakTimeString.refresh();
  }

  void enableEndBreakTimeButton() {
    showBreakTimeButtonSkeleton.value = false;
    canBreakTimeButtonClicked.value = true;
    breakTimeString.value = "end_break_time".tr;
    breakTimeButtonColor.value = AppColors.redAccent.shade100;

    breakTimeString.refresh();
    breakTimeButtonColor.refresh();
    showBreakTimeButtonSkeleton.refresh();
    breakTimeString.refresh();
  }

// user ga bisa break time kalau blm absen
  void breakTimeAction() {
    if (!canBreakTimeButtonClicked.value) {
      return;
    }

    if (attendance.value == null) {
      util.showDialogOk(Get.context!, "alert".tr, 'not_found'.tr);
      return;
    } else if (attendance.value!.canBreakTime!) {
      if (breakTime.value?.isStarted != true) {
        Get.toNamed(Routes.START_BREAK_TIME);
      } else if (breakTime.value!.isCanEnd!) {
        Get.toNamed(Routes.END_BREAK_TIME);
      } else if (breakTime.value!.isEnded!) {
        util.showDialogOk(Get.context!, "alert".tr, 'ended'.tr);
      }
    }
  }
}
