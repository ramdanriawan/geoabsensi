import 'package:flutter/material.dart';
import 'package:geoabsensi/app/data/remote/models/attendance/attendance_model.dart';
import 'package:geoabsensi/app/data/remote/models/break_time/break_time_model.dart';
import 'package:geoabsensi/app/data/remote/models/break_time/dtos/break_time_store_dto.dart';
import 'package:geoabsensi/app/data/remote/models/break_time/providers/break_time_provider.dart';
import 'package:geoabsensi/app/data/remote/models/break_type/break_type_model.dart';
import 'package:geoabsensi/core/helpers/util.dart';
import 'package:geoabsensi/core/widgets/CustomLoadingOverFlayDialog.dart';
import 'package:geoabsensi/core/widgets/CustomMenuSelection.dart';
import 'package:geoabsensi/infrastructure/dal/services/AttendanceService.dart';
import 'package:geoabsensi/infrastructure/dal/services/BreakTimeService.dart';
import 'package:geoabsensi/infrastructure/dal/services/BreakTypeService.dart';
import 'package:geoabsensi/infrastructure/services/application_service.dart';
import 'package:geoabsensi/presentation/Home/controllers/home.controller.dart';
import 'package:get/get.dart';

class EndBreakTimeController extends GetxController {
  //TODO: Implement EndBreakTimeController
  var homeController = Get.find<HomeController>();
  var applicationService = Get.find<ApplicationService>();
  var breakTypeSelected = 'Lunch'.obs;

  Rx<BreakTime?> breakTime = Rx<BreakTime?>(null);

  var attendance = Rx<Attendance?>(null);

  var breakTimeService = Get.find<BreakTimeService>();
  var attendanceService = Get.find<AttendanceService>();
  var breakTypeService = Get.find<BreakTypeService>();

  late Rx<List<CustomSelectionMenuItem>> breakTypes =
      Rx<List<CustomSelectionMenuItem>>([]);

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    breakTime.value = breakTimeService.breakTime.value;

    toggleBreakTimeMenuSelected();

    breakTimeService.breakTime.listen((newValue) {
      breakTime.value = newValue;

      toggleBreakTimeMenuSelected();
    });

    attendanceService.attendance.listen((newValue) {
      attendance.value = newValue;
    });

    addBreakTypes(breakTypeService.breakTypeList.value);
    breakTypeService.breakTypeList.listen((newValue) {
      addBreakTypes(breakTypeService.breakTypeList.value);
    });
  }

  void addBreakTypes(List<BreakType> breakTypeList) {
    for (var item in breakTypeList) {
      breakTypes.value.add(CustomSelectionMenuItem(
          id: item.id,
          name: item.name!,
          icon: Icons.data_array,
          isSelected: false));
    }

    breakTypes.value.first.isSelected = true;

    breakTypes.refresh();
  }

  void toggleBreakTimeMenuSelected() {
    for (var e in breakTypes.value) {
      e.isSelected = false;
    }

    for (var e in breakTypes.value) {
      bool isSelected = e.name
          .toLowerCase()
          .contains(breakTime.value!.breakType!.name!.toLowerCase());

      e.isSelected = isSelected;
    }

    breakTypes.refresh();
  }

  void endBreakTime() {
    util.showDialogOkCancel(Get.context!, "alert".tr, "end_break_time_now".tr,
        () async {
      Get.close(0);

      Future.delayed(Duration(milliseconds: 250), () async {
        var breakTimeStoreDto = BreakTimeStoreDto.fromJson({});

        await Get.dialog(CustomLoadingOverFlaydialog<BreakTime>(
          future: BreakTimeProvider().endBreakTime(breakTimeStoreDto),
          onSuccess: (data) {
            util.showToast('success'.tr);

            breakTimeService.getLastUpdate();
          },
        ));

        Get.close(0);
      });
    });
  }
}
