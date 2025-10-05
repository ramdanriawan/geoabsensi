import 'package:flutter/animation.dart';
import 'package:flutter/cupertino.dart';
import 'package:geoabsensi/app/data/remote/models/visit/visit_model.dart';
import 'package:geoabsensi/app/data/remote/models/visit/providers/visit_provider.dart';
import 'package:geoabsensi/infrastructure/dal/services/OffDayService.dart';
import 'package:geoabsensi/infrastructure/dal/services/VisitService.dart';
import 'package:geoabsensi/infrastructure/navigation/routes.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart';
import 'package:get/get.dart';

class VisitController extends GetxController {
  // off day
  late RxString visitString;
  late Rx<Color> visitButtonColor;
  late RxBool canVisitButtonClicked;
  late RxBool showVisitButtonSkeleton;

  late Rx<Visit?> visit;

  late var visitService = Get.find<VisitService>();

  late var offDayService = Get.find<OffDayService>();

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    // initializazi
    showVisitButtonSkeleton = false.obs;
    canVisitButtonClicked = false.obs;
    visitString = "start_visit".tr.obs;
    visitButtonColor = AppColors.grey.shade400.obs;
    visit = Rx<Visit?>(null);

    visit.value = visitService.visit.value;

    visitChecking();

    visitService.visit.listen((newValue) {
      visit.value = newValue;

      visitChecking();
    });

    // kalau lagi cuti menunya g aktif
    Future.delayed(Duration(seconds: 1), () {
      offDayService.offDay.listen((newValue) {
        if (newValue!.isOnOffDay!) {
          setVisitButtonDefaultAttribute();
        }
      });

      offDayService.getLastUpdate();
    });

    setVisitButtonDefaultAttribute();
  }

  void setVisitButtonDefaultAttribute() {
    // set default value
    showVisitButtonSkeleton.value = false;
    canVisitButtonClicked.value = false;
    visitString.value = "start_visit".tr;
    visitButtonColor.value = AppColors.grey.shade400;

    visitString.refresh();
    visitButtonColor.refresh();
    showVisitButtonSkeleton.refresh();
    visitString.refresh();
  }

  // akan di cek kalo sudah melakukan absensi
  void visitChecking() {
    setVisitButtonDefaultAttribute();

    VisitProvider().findOneByUserId().then((either) {
      either.fold((ifLeft) {
        enableStartVisitButton();
      }, (ifRight) {
        visit.value = ifRight.data!;

        // kalau dia lagi off day
        if (visit.value!.isCheckIn!) {
          enableStartVisitButton();
        }
      });
    });
  }

  void enableStartVisitButton() {
    showVisitButtonSkeleton.value = false;
    canVisitButtonClicked.value = true;
    visitString.value = "start_visit".tr;
    visitButtonColor.value = AppColors.primaryTheme.shade100;

    visitString.refresh();
    visitButtonColor.refresh();
    showVisitButtonSkeleton.refresh();
    visitString.refresh();
  }

  void enableEndVisitButton() {
    showVisitButtonSkeleton.value = false;
    canVisitButtonClicked.value = true;
    visitString.value = "on_visit".tr;
    visitButtonColor.value = AppColors.redAccent.shade100;

    visitString.refresh();
    visitButtonColor.refresh();
    showVisitButtonSkeleton.refresh();
    visitString.refresh();
  }

  void visitAction() {
    if (!canVisitButtonClicked.value) {
      return;
    }

    Get.toNamed(Routes.START_VISIT);
  }
}
