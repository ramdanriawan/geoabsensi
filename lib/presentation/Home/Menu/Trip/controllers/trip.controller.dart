import 'package:flutter/animation.dart';
import 'package:flutter/cupertino.dart';
import 'package:geoabsensi/app/data/remote/models/trip/trip_model.dart';
import 'package:geoabsensi/app/data/remote/models/trip/providers/trip_provider.dart';
import 'package:geoabsensi/core/helpers/util.dart';
import 'package:geoabsensi/infrastructure/dal/services/OffDayService.dart';
import 'package:geoabsensi/infrastructure/dal/services/TripService.dart';
import 'package:geoabsensi/infrastructure/navigation/routes.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart';
import 'package:get/get.dart';

class TripController extends GetxController {
  // off day
  late RxString tripString;
  late Rx<Color> tripButtonColor;
  late RxBool canTripButtonClicked;
  late RxBool showTripButtonSkeleton;

  late Rx<Trip?> trip;

  late var tripService = Get.find<TripService>();
  late var offDayService = Get.find<OffDayService>();

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    // initializazi
    showTripButtonSkeleton = false.obs;
    canTripButtonClicked = false.obs;
    tripString = "start_trip".tr.obs;
    tripButtonColor = AppColors.grey.shade400.obs;
    trip = Rx<Trip?>(null);

    trip.value = tripService.trip.value;

    tripChecking();

    tripService.trip.listen((newValue) {
      trip.value = newValue;

      tripChecking();
    });

    // kalau lagi cuti menunya g aktif
    Future.delayed(Duration(seconds: 1), () {
      offDayService.offDay.listen((newValue) {
        if (newValue!.isOnOffDay!) {
          setTripButtonDefaultAttribute();
        }
      });

      offDayService.getLastUpdate();
    });

    setTripButtonDefaultAttribute();
  }

  void setTripButtonDefaultAttribute() {
    // set default value
    showTripButtonSkeleton.value = false;
    canTripButtonClicked.value = false;
    tripString.value = "start_trip".tr;
    tripButtonColor.value = AppColors.grey.shade400;

    tripString.refresh();
    tripButtonColor.refresh();
    showTripButtonSkeleton.refresh();
    tripString.refresh();
  }

  // akan di cek kalo sudah melakukan absensi
  void tripChecking() {
    setTripButtonDefaultAttribute();

    TripProvider().findOneByUserId().then((either) {
      either.fold((ifLeft) {
        enableStartTripButton();
      }, (ifRight) {
        trip.value = ifRight.data!;

        if (trip.value?.isEnded == true) {
          setTripButtonDefaultAttribute();

          return;
        }

        // kalau dia belum off day
        if (!trip.value!.isStarted!) {
          enableStartTripButton();
        }

        // kalau dia lagi off day
        else if (trip.value!.isStarted!) {
          enableEndTripButton();
        }
      });
    });
  }

  void enableStartTripButton() {
    showTripButtonSkeleton.value = false;
    canTripButtonClicked.value = true;
    tripString.value = "start_trip".tr;
    tripButtonColor.value = AppColors.primaryTheme.shade100;

    tripString.refresh();
    tripButtonColor.refresh();
    showTripButtonSkeleton.refresh();
    tripString.refresh();
  }

  void enableEndTripButton() {
    showTripButtonSkeleton.value = false;
    canTripButtonClicked.value = true;
    tripString.value = "on_trip".tr;
    tripButtonColor.value = AppColors.redAccent.shade100;

    tripString.refresh();
    tripButtonColor.refresh();
    showTripButtonSkeleton.refresh();
    tripString.refresh();
  }

  void tripAction() {
    if(!canTripButtonClicked.value) {
      return;
    }

    if (trip.value?.isWaiting == true) {
      util.showDialogOk(Get.context!, "alert".tr, 'waiting'.tr);

      return;
    }

    if (trip.value?.isStarted != true) {
      Get.toNamed(Routes.START_TRIP);
    }

    if (trip.value?.isEnded == true) {
      Get.toNamed(Routes.START_TRIP);
    }
  }
}
