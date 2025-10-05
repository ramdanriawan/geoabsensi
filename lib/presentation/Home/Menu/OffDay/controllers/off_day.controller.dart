import 'package:flutter/animation.dart';
import 'package:flutter/cupertino.dart';
import 'package:geoabsensi/app/data/remote/models/attendance/attendance_model.dart';
import 'package:geoabsensi/app/data/remote/models/off_day/off_day_model.dart';
import 'package:geoabsensi/app/data/remote/models/off_day/providers/off_day_provider.dart';
import 'package:geoabsensi/core/helpers/util.dart';
import 'package:geoabsensi/infrastructure/dal/services/AttendanceService.dart';
import 'package:geoabsensi/infrastructure/dal/services/OffDayService.dart';
import 'package:geoabsensi/infrastructure/navigation/routes.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart';
import 'package:get/get.dart';

class OffDayController extends GetxController {
  // off day
  late RxString offDayString;
  late Rx<Color> offDayButtonColor;
  late RxBool canOffDayButtonClicked;
  late RxBool showOffDayButtonSkeleton;

  late Rx<OffDay?> offDay;

  late var offDayService = Get.find<OffDayService>();

  late var attendanceService = Get.find<AttendanceService>();

  late var attendance = Rx<Attendance?>(null);
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    // initializazi
    showOffDayButtonSkeleton = false.obs;
    canOffDayButtonClicked = false.obs;
    offDayString = "start_off_day".tr.obs;
    offDayButtonColor = AppColors.grey.shade400.obs;
    offDay = Rx<OffDay?>(null);

    offDay.value = offDayService.offDay.value;

    offDayChecking();

    offDayService.offDay.listen((newValue) {
      offDay.value = newValue;

      offDayChecking();
    });


    setOffDayButtonDefaultAttribute();
  }

  void setOffDayButtonDefaultAttribute() {
    // set default value
    showOffDayButtonSkeleton.value = false;
    canOffDayButtonClicked.value = false;
    offDayString.value = "start_off_day".tr;
    offDayButtonColor.value = AppColors.grey.shade400;

    offDayString.refresh();
    offDayButtonColor.refresh();
    showOffDayButtonSkeleton.refresh();
    offDayString.refresh();
  }

  // akan di cek kalo sudah melakukan absensi
  void offDayChecking() {
    setOffDayButtonDefaultAttribute();

    OffDayProvider().findOneByUserId().then((either) {
      either.fold((ifLeft) {
        enableStartOffDayButton();
      }, (ifRight) {
        offDay.value = ifRight.data!;

        // kalau dia belum off day
        if (!offDay.value!.isStarted!) {
          enableStartOffDayButton();
        }

        // kalau dia lagi off day
        else if (offDay.value!.isOnOffDay!) {
          enableEndOffDayButton();
        }
      });
    });
  }

  void enableStartOffDayButton() {
    showOffDayButtonSkeleton.value = false;
    canOffDayButtonClicked.value = true;
    offDayString.value = "start_off_day".tr;
    offDayButtonColor.value = AppColors.primaryTheme.shade100;

    offDayString.refresh();
    offDayButtonColor.refresh();
    showOffDayButtonSkeleton.refresh();
    offDayString.refresh();
  }

  void enableEndOffDayButton() {
    showOffDayButtonSkeleton.value = false;
    canOffDayButtonClicked.value = true;
    offDayString.value = "on_off_day".tr;
    offDayButtonColor.value = AppColors.redAccent.shade100;

    offDayString.refresh();
    offDayButtonColor.refresh();
    showOffDayButtonSkeleton.refresh();
    offDayString.refresh();
  }

  void offDayAction() {
    if(!canOffDayButtonClicked.value) {
      return;
    }

    if(offDay.value?.isWaiting == true) {
      util.showDialogOk(Get.context!, "alert".tr, 'waiting'.tr);

      return;
    }

    if (offDay.value?.isStarted != true) {
      Get.toNamed(Routes.START_OFF_DAY);
    } else if (offDay.value!.isEnded!) {
      util.showDialogOk(Get.context!, "alert".tr, 'ended'.tr);
    }
  }
}