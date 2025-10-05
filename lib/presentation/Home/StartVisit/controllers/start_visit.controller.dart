import 'package:flutter/material.dart';
import 'package:geoabsensi/app/data/remote/models/visit/dtos/visit_store_dto.dart';
import 'package:geoabsensi/app/data/remote/models/visit/providers/visit_provider.dart';
import 'package:geoabsensi/app/data/remote/models/visit/visit_model.dart';
import 'package:geoabsensi/app/data/remote/models/visit_type/visit_type_model.dart';
import 'package:geoabsensi/core/helpers/util.dart';
import 'package:geoabsensi/core/widgets/CustomLoadingOverFlayDialog.dart';
import 'package:geoabsensi/core/widgets/CustomMenuSelection.dart';
import 'package:geoabsensi/infrastructure/dal/services/VisitService.dart';
import 'package:geoabsensi/infrastructure/dal/services/VisitTypeService.dart';
import 'package:geoabsensi/infrastructure/navigation/routes.dart';
import 'package:geoabsensi/infrastructure/services/application_service.dart';
import 'package:geoabsensi/infrastructure/services/theme_service.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart';
import 'package:geoabsensi/presentation/Home/StartVisit/StartAttendanceVisit/controllers/start_attendance_visit.controller.dart';
import 'package:geoabsensi/presentation/Home/controllers/home.controller.dart';
import 'package:get/get.dart';

class StartVisitController extends GetxController {
  //TODO: Implement StartVisitController
  var homeController = Get.find<HomeController>();
  var applicationService = Get.find<ApplicationService>();
  var themeService = Get.find<ThemeService>();

  Rx<Visit?> visit = Rx<Visit?>(null);

  var visitService = Get.find<VisitService>();
  var visitTypeService = Get.find<VisitTypeService>();

  late Rx<List<CustomSelectionMenuItem>> visitTypes = Rx<List<CustomSelectionMenuItem>>([]);
  //
  // late RxList<CustomSelectionMenuItem> offTypes = [
  //   CustomSelectionMenuItem(
  //       id: 1,
  //       name: 'Prospecting Visit',
  //       icon: Icons.travel_explore,
  //       isSelected: true),
  //   CustomSelectionMenuItem(id: 2, name: 'Follow-up Visit', icon: Icons.update),
  //   CustomSelectionMenuItem(
  //       id: 3, name: 'Customer Onboarding', icon: Icons.person_add_alt_1),
  //   CustomSelectionMenuItem(
  //       id: 4, name: 'After Sales Visit', icon: Icons.support_agent),
  //   CustomSelectionMenuItem(
  //       id: 5, name: 'Relationship Visit', icon: Icons.handshake),
  //   CustomSelectionMenuItem(id: 6, name: 'Other', icon: Icons.more_horiz),
  // ].obs;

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
    visit.value = visitService.visit.value;

    visitService.visit.listen((newValue) {
      visit.value = newValue;
    });
  
    addTypes(visitTypeService.visitTypeList.value);
    visitTypeService.visitTypeList.listen((newValue) {
      addTypes(visitTypeService.visitTypeList.value);
    });
  }

  void addTypes(List<VisitType> visitTypeList) {
    for (var item in visitTypeList) {
      visitTypes.value.add(CustomSelectionMenuItem(
          id: item.id,
          name: item.name!,
          icon: Icons.data_array,
          isSelected: false));
    }

    visitTypes.value.first.isSelected = true;

    visitTypes.refresh();
  }

  void store(dynamic selectedId) async {
    // buka halaman attendance dan absen di sana
    await Get.toNamed(Routes.START_ATTENDANCE_VISIT);
//
    var attendanceVisitController = Get.find<StartAttendanceVisitController>();

    var lat = attendanceVisitController.geolocatorService.lat;
    var lng = attendanceVisitController.geolocatorService.lng;
    var picture = await util.testCompressAndGetFile(attendanceVisitController.picture.value!);

    util.showDialogOkCancel(Get.context!, "alert".tr, "start_visit_now".tr,
        () async {
      Get.close(0);

      Future.delayed(Duration(milliseconds: 250), () async {
        var visitStoreDto = VisitStoreDto.fromJson({
          'visit_type_id': selectedId,
          "lat": lat.value,
          "lng": lng.value,
        });

        await Get.dialog(CustomLoadingOverFlaydialog<Visit>(
          future:
              VisitProvider().storeOneAndGetData(visitStoreDto, file: picture),
          onSuccess: (data) {
            util.showToast('success'.tr);

            visitService.getLastUpdate();
          },
        ));

        Get.close(0);
      });
    });
  }
}
