import 'package:flutter/material.dart';
import 'package:geoabsensi/app/data/remote/models/trip/dtos/trip_store_dto.dart';
import 'package:geoabsensi/app/data/remote/models/trip/providers/trip_provider.dart';
import 'package:geoabsensi/app/data/remote/models/trip/trip_model.dart';
import 'package:geoabsensi/app/data/remote/models/trip_type/trip_type_model.dart';
import 'package:geoabsensi/core/helpers/util.dart';
import 'package:geoabsensi/core/widgets/CustomLoadingOverFlayDialog.dart';
import 'package:geoabsensi/core/widgets/CustomMenuSelection.dart';
import 'package:geoabsensi/infrastructure/dal/services/TripService.dart';
import 'package:geoabsensi/infrastructure/dal/services/TripTypeService.dart';
import 'package:geoabsensi/infrastructure/navigation/routes.dart';
import 'package:geoabsensi/infrastructure/services/application_service.dart';
import 'package:geoabsensi/infrastructure/services/theme_service.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart';
import 'package:geoabsensi/presentation/Home/StartTrip/StartAttendanceTrip/controllers/start_attendance_trip.controller.dart';
import 'package:geoabsensi/presentation/Home/controllers/home.controller.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class StartTripController extends GetxController {
  //TODO: Implement StartTripController
  var homeController = Get.find<HomeController>();
  var applicationService = Get.find<ApplicationService>();
  var themeService = Get.find<ThemeService>();

  Rx<Trip?> trip = Rx<Trip?>(null);

  var tripService = Get.find<TripService>();
  var tripTypeService = Get.find<TripTypeService>();

  // late RxList<CustomSelectionMenuItem> offTypes = [
  //   CustomSelectionMenuItem(
  //       id: 1, name: 'Client Visit', icon: Icons.handshake, isSelected: true),
  //   CustomSelectionMenuItem(
  //       id: 2, name: 'Rapat di Kantor Cabang', icon: Icons.business_center),
  //   CustomSelectionMenuItem(id: 3, name: 'Workshop', icon: Icons.school),
  //   CustomSelectionMenuItem(
  //       id: 4, name: 'Conference', icon: Icons.record_voice_over),
  //   CustomSelectionMenuItem(
  //       id: 5, name: 'Site Inspection', icon: Icons.visibility),
  //   CustomSelectionMenuItem(id: 6, name: 'Business Trip', icon: Icons.luggage),
  //   CustomSelectionMenuItem(id: 7, name: 'Audit Visit', icon: Icons.fact_check),
  //   CustomSelectionMenuItem(id: 8, name: 'Other', icon: Icons.help_outline),
  // ].obs;

  late Rx<List<CustomSelectionMenuItem>> tripTypes =
      Rx<List<CustomSelectionMenuItem>>([]);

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
    trip.value = tripService.trip.value;

    tripService.trip.listen((newValue) {
      trip.value = newValue;
    });

    addTypes(tripTypeService.tripTypeList.value);
    tripTypeService.tripTypeList.listen((newValue) {
      addTypes(tripTypeService.tripTypeList.value);
    });
  }

  void addTypes(List<TripType> tripTypeList) {
    for (var item in tripTypeList) {
      tripTypes.value.add(CustomSelectionMenuItem(
          id: item.id,
          name: item.name!,
          icon: Icons.data_array,
          isSelected: false));
    }

    tripTypes.value.first.isSelected = true;

    tripTypes.refresh();
  }

  void store(dynamic selectedId) async {
    var selectedRange = await pickDateRange();

    if (selectedRange == null) {
      return;
    }

    // buka halaman attendance dan absen di sana
    await Get.toNamed(Routes.START_ATTENDANCE_TRIP);

    var attendanceTripController = Get.find<StartAttendanceTripController>();

    var lat = attendanceTripController.geolocatorService.lat;
    var lng = attendanceTripController.geolocatorService.lng;

    var picture = await util
        .testCompressAndGetFile(attendanceTripController.picture.value!);

    util.showDialogOkCancel(Get.context!, "alert".tr, "start_trip_now".tr,
        () async {
      Get.close(0);

      Future.delayed(Duration(milliseconds: 250), () async {
        var tripStoreDto = TripStoreDto.fromJson({
          'trip_type_id': selectedId,
          'start_date':
              DateFormat("yyyy-MM-dd").format(selectedRange.start).toString(),
          'end_date':
              DateFormat("yyyy-MM-dd").format(selectedRange.end).toString(),
          "lat": lat.value,
          "lng": lng.value,
        });

        await Get.dialog(CustomLoadingOverFlaydialog<Trip>(
          future:
              TripProvider().storeOneAndGetData(tripStoreDto, file: picture),
          onSuccess: (data) {
            util.showToast('success'.tr);

            tripService.getLastUpdate();
          },
        ));

        Get.close(0);
      });
    });
  }
}
