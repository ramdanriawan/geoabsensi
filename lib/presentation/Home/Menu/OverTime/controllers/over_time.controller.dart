import 'package:flutter/animation.dart';
import 'package:geoabsensi/app/data/remote/models/attendance/attendance_model.dart';
import 'package:geoabsensi/app/data/remote/models/over_time/over_time_model.dart';
import 'package:geoabsensi/app/data/remote/models/over_time/providers/over_time_provider.dart';
import 'package:geoabsensi/core/helpers/util.dart';
import 'package:geoabsensi/infrastructure/dal/services/AttendanceService.dart';
import 'package:geoabsensi/infrastructure/dal/services/OffDayService.dart';
import 'package:geoabsensi/infrastructure/dal/services/OverTimeService.dart';
import 'package:geoabsensi/infrastructure/navigation/routes.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart';
import 'package:get/get.dart';

class OverTimeController extends GetxController {
  // over time
  late RxString overTimeString;
  late Rx<Color> overTimeButtonColor;
  late RxBool canOverTimeButtonClicked;
  late RxBool showOverTimeButtonSkeleton;

  late Rx<OverTime?> overTime;
  late Rx<Attendance?> attendance;

  late var overTimeService = Get.find<OverTimeService>();
  late var attendanceService = Get.find<AttendanceService>();
  late var offDayService = Get.find<OffDayService>();

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    // initializazi
    showOverTimeButtonSkeleton = false.obs;
    canOverTimeButtonClicked = false.obs;
    overTimeString = "start_over_time".tr.obs;
    overTimeButtonColor = AppColors.grey.shade400.obs;
    overTime = Rx<OverTime?>(null);
    attendance = Rx<Attendance?>(null);

    overTime.value = overTimeService.overTime.value;

    overTimeChecking();

    overTimeService.overTime.listen((newValue) {
      overTime.value = newValue;

      overTimeChecking();
    });

    attendance.value = attendanceService.attendance.value;

    attendanceService.attendance.listen((newValue) {
      attendance.value = newValue;

      overTimeChecking();
    });
// kalau lagi cuti menunya g aktif
    Future.delayed(Duration(seconds: 1), () {
      offDayService.offDay.listen((newValue) {
        if (newValue!.isOnOffDay!) {
          setOverTimeButtonDefaultAttribute();
        }
      });

      offDayService.getLastUpdate();
    });

    setOverTimeButtonDefaultAttribute();
  }

  void setOverTimeButtonDefaultAttribute() {
    // set default value
    showOverTimeButtonSkeleton.value = false;
    canOverTimeButtonClicked.value = false;
    overTimeString.value = "start_over_time".tr;
    overTimeButtonColor.value = AppColors.grey.shade400;

    overTimeString.refresh();
    overTimeButtonColor.refresh();
    showOverTimeButtonSkeleton.refresh();
    overTimeString.refresh();
  }

  // akan di cek kalo sudah melakukan absensi
  void overTimeChecking() {
    setOverTimeButtonDefaultAttribute();

    OverTimeProvider().findOneByUserId().then((either) {
      either.fold((ifLeft) {
        // kalau belum absen
        if (attendance.value == null) {
          setOverTimeButtonDefaultAttribute();
        }

        // kalau udah absen dia bisa over time
        else if (attendance.value!.canOverTime!) {
          enableStartOverTimeButton();
        } else if (!attendance.value!.canOverTime!) {
          // selebihnya ga bisa mungkin aja ada error
          setOverTimeButtonDefaultAttribute();
        } else {
          // selebihnya ga bisa mungkin aja ada error
          setOverTimeButtonDefaultAttribute();

          util.showDialogOk(
              Get.context!, 'error'.tr, ifLeft.data!.getErrorsString());
        }
      }, (ifRight) {
        overTime.value = ifRight.data!;

        // kalau dia belum over time
        if (!overTime.value!.isStarted!) {
          enableStartOverTimeButton();
        }

        // kalau dia udah over time
        else if (overTime.value!.isCanEnd!) {
          enableEndOverTimeButton();
        }

        // kalau dia udah absen pulang
        else if (overTime.value!.isEnded!) {
          setOverTimeButtonDefaultAttribute();
        }
      });
    });
  }

  void enableStartOverTimeButton() {
    showOverTimeButtonSkeleton.value = false;
    canOverTimeButtonClicked.value = true;
    overTimeString.value = "start_over_time".tr;
    overTimeButtonColor.value = AppColors.primaryTheme.shade100;

    overTimeString.refresh();
    overTimeButtonColor.refresh();
    showOverTimeButtonSkeleton.refresh();
    overTimeString.refresh();
  }

  void enableEndOverTimeButton() {
    showOverTimeButtonSkeleton.value = false;
    canOverTimeButtonClicked.value = true;
    overTimeString.value = "end_over_time".tr;
    overTimeButtonColor.value = AppColors.redAccent.shade100;

    overTimeString.refresh();
    overTimeButtonColor.refresh();
    showOverTimeButtonSkeleton.refresh();
    overTimeString.refresh();
  }

// user ga bisa over time kalau blm absen
  void overTimeAction() {
    if (!canOverTimeButtonClicked.value) {
      return;
    }

    if (attendance.value == null) {
      util.showDialogOk(Get.context!, "alert".tr, 'not_found'.tr);
      return;
    } else if (attendance.value!.canOverTime!) {
      if (overTime.value?.isStarted != true) {
        Get.toNamed(Routes.START_OVER_TIME);
      } else if (overTime.value!.isCanEnd!) {
        Get.toNamed(Routes.END_OVER_TIME);
      } else if (overTime.value!.isEnded!) {
        util.showDialogOk(Get.context!, "alert".tr, 'ended'.tr);
      }
    }
  }
}
