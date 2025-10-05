import 'package:flutter/material.dart';
import 'package:geoabsensi/app/data/remote/models/off_day/off_day_model.dart';
import 'package:geoabsensi/app/data/remote/models/off_day/dtos/off_day_store_dto.dart';
import 'package:geoabsensi/app/data/remote/models/off_day/providers/off_day_provider.dart';
import 'package:geoabsensi/app/data/remote/models/off_type/off_type_model.dart';
import 'package:geoabsensi/core/helpers/util.dart';
import 'package:geoabsensi/core/widgets/CustomLoadingOverFlayDialog.dart';
import 'package:geoabsensi/core/widgets/CustomMenuSelection.dart';
import 'package:geoabsensi/infrastructure/dal/services/OffDayService.dart';
import 'package:geoabsensi/infrastructure/dal/services/OffTypeService.dart';
import 'package:geoabsensi/infrastructure/services/application_service.dart';
import 'package:geoabsensi/infrastructure/services/theme_service.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart';
import 'package:geoabsensi/presentation/Home/controllers/home.controller.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class StartOffDayController extends GetxController {
  //TODO: Implement StartOffDayController
  var homeController = Get.find<HomeController>();
  var applicationService = Get.find<ApplicationService>();
  var themeService = Get.find<ThemeService>();

  Rx<OffDay?> offDay = Rx<OffDay?>(null);

  var offDayService = Get.find<OffDayService>();
  var offTypeService = Get.find<OffTypeService>();
  
  //
  // late Rx<List<CustomSelectionMenuItem>> offTypes = [
  //   CustomSelectionMenuItem(
  //       id: 1, name: 'Annual', icon: Icons.calendar_today, isSelected: true),
  //   CustomSelectionMenuItem(id: 2, name: 'Sick', icon: Icons.healing),
  //   CustomSelectionMenuItem(
  //       id: 3, name: 'Maternity', icon: Icons.pregnant_woman),
  //   CustomSelectionMenuItem(
  //       id: 4, name: 'Paternity', icon: Icons.family_restroom),
  //   CustomSelectionMenuItem(
  //       id: 5, name: 'Extended', icon: Icons.flight_takeoff),
  //   CustomSelectionMenuItem(id: 6, name: 'Marriage', icon: Icons.favorite),
  //   CustomSelectionMenuItem(
  //       id: 7, name: 'Bereavement', icon: Icons.sentiment_dissatisfied),
  //   CustomSelectionMenuItem(id: 8, name: 'Other', icon: Icons.start),
  // ].obs;
  
  
  
  late Rx<List<CustomSelectionMenuItem>> offTypes = Rx<List<CustomSelectionMenuItem>>([
    
  ]);

  Future<DateTimeRange?> pickDateRange() async {
    final DateTime now = DateTime.now();
    final DateTimeRange? picked = await showDateRangePicker(
      context: Get.context!,
      firstDate: DateTime(now.year, now.month, now.day - 1),
      lastDate: DateTime(now.year, now.month, now.day + 30),
      initialDateRange: DateTimeRange(
        start: now,
        end: now.add(Duration(days: 30)),
      ),
      helpText: 'select_date_range'.tr,
      saveText: 'save'.tr,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
                  primary:
                      themeService.getDefaultThemeData()!.colorScheme.primary,
                  // Warna teks & header
                  surface: AppColors.primaryTheme.shade400,
                  onPrimary: AppColors.white,
                  //
                  // ⬇️ Ini penting untuk background selection range
                ),
          ),
          child: child!,
        );
      },
    );

    return picked;
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    offDay.value = offDayService.offDay.value;

    offDayService.offDay.listen((newValue) {
      offDay.value = newValue;
    });
    
    
    addTypes(offTypeService.offTypeList.value);
    offTypeService.offTypeList.listen((newValue) {
      addTypes(offTypeService.offTypeList.value);
    });
  }

  void addTypes(List<OffType> offTypeList) {
    for (var item in offTypeList) {
      offTypes.value.add(CustomSelectionMenuItem(
          id: item.id,
          name: item.name!,
          icon: Icons.data_array,
          isSelected: false));
    }

    offTypes.value.first.isSelected = true;

    offTypes.refresh();
  }
  
  void store(dynamic selectedId) async {
    var selectedRange = await pickDateRange();

    if (selectedRange == null) {
      return;
    }

    util.showDialogOkCancel(Get.context!, "alert".tr, "start_off_day_now".tr,
        () async {
      Get.close(0);

      Future.delayed(Duration(milliseconds: 250), () async {
        var offDayStoreDto = OffDayStoreDto.fromJson({
          'off_type_id': selectedId,
          'start_date':
              DateFormat("yyyy-MM-dd").format(selectedRange.start).toString(),
          'end_date':
              DateFormat("yyyy-MM-dd").format(selectedRange.end).toString(),
        });

        await Get.dialog(CustomLoadingOverFlaydialog<OffDay>(
          future: OffDayProvider().storeOneAndGetData(offDayStoreDto),
          onSuccess: (data) {
            util.showToast('success'.tr);

            offDayService.getLastUpdate();
          },
        ));

        Get.close(0);
      });
    });
  }
}
