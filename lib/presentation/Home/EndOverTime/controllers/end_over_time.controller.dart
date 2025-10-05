import 'package:flutter/material.dart';
import 'package:geoabsensi/app/data/remote/models/attendance/attendance_model.dart';
import 'package:geoabsensi/app/data/remote/models/over_time/over_time_model.dart';
import 'package:geoabsensi/app/data/remote/models/over_time/dtos/over_time_store_dto.dart';
import 'package:geoabsensi/app/data/remote/models/over_time/providers/over_time_provider.dart';
import 'package:geoabsensi/app/data/remote/models/over_type/over_type_model.dart';
import 'package:geoabsensi/core/helpers/util.dart';
import 'package:geoabsensi/core/widgets/CustomLoadingOverFlayDialog.dart';
import 'package:geoabsensi/core/widgets/CustomMenuSelection.dart';
import 'package:geoabsensi/infrastructure/dal/services/AttendanceService.dart';
import 'package:geoabsensi/infrastructure/dal/services/OverTimeService.dart';
import 'package:geoabsensi/infrastructure/dal/services/OverTypeService.dart';
import 'package:geoabsensi/infrastructure/services/application_service.dart';
import 'package:geoabsensi/presentation/Home/controllers/home.controller.dart';
import 'package:get/get.dart';

class EndOverTimeController extends GetxController {
  //TODO: Implement EndOverTimeController
  var homeController = Get.find<HomeController>();
  var applicationService = Get.find<ApplicationService>();
  var overTypeSelected = 'Lunch'.obs;

  Rx<OverTime?> overTime = Rx<OverTime?>(null);

  var attendance = Rx<Attendance?>(null);

  var overTimeService = Get.find<OverTimeService>();
  var attendanceService = Get.find<AttendanceService>();
  var overTypeService = Get.find<OverTypeService>();

  late Rx<List<CustomSelectionMenuItem>> overTypes = Rx<List<CustomSelectionMenuItem>>([

  ]);


  // late Rx<List<CustomSelectionMenuItem>> overTypes = [
  //   CustomSelectionMenuItem(
  //       id: 'voluntary', name: 'Voluntary', icon: Icons.front_hand, isSelected: true),
  //   CustomSelectionMenuItem(id: 'mandatory', name: 'Mandatory', icon: Icons.add_alert),
  // ].obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    overTime.value = overTimeService.overTime.value;

    toggleOverTimeMenuSelected();

    overTimeService.overTime.listen((newValue) {
      overTime.value = newValue;

      toggleOverTimeMenuSelected();
    });

    attendanceService.attendance.listen((newValue) {
      attendance.value = newValue;
    });



    addTypes(overTypeService.overTypeList.value);
    overTypeService.overTypeList.listen((newValue) {
      addTypes(overTypeService.overTypeList.value);
    });
  }

  void addTypes(List<OverType> overTypeList) {
    for (var item in overTypeList) {
      overTypes.value.add(CustomSelectionMenuItem(
          id: item.id,
          name: item.name!,
          icon: Icons.data_array,
          isSelected: false));
    }

    overTypes.value.first.isSelected = true;

    overTypes.refresh();
  }

  void toggleOverTimeMenuSelected() {
    for (var e in overTypes.value) {
      e.isSelected = false;
    }

    for (var e in overTypes.value) {
      bool isSelected = e.id
          .toLowerCase()
          .contains(overTime.value!.overType!.toLowerCase());

      e.isSelected = isSelected;
    }

    overTypes.refresh();
  }

  void endOverTime() {
    util.showDialogOkCancel(Get.context!, "alert".tr, "end_over_time_now".tr,
        () async {
      Get.close(0);

      Future.delayed(Duration(milliseconds: 250), () async {
        var overTimeStoreDto = OverTimeStoreDto.fromJson({});

        await Get.dialog(CustomLoadingOverFlaydialog<OverTime>(
          future: OverTimeProvider().endOverTime(overTimeStoreDto),
          onSuccess: (data) {
            util.showToast('success'.tr);

            overTimeService.getLastUpdate();
          },
        ));

        Get.close(0);
      });
    });
  }
}
