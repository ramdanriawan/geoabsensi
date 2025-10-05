import 'package:flutter/cupertino.dart';
import 'package:geoabsensi/app/data/remote/models/break_time/break_time_model.dart';
import 'package:geoabsensi/app/data/remote/models/off_day/off_day_model.dart';
import 'package:geoabsensi/app/data/remote/models/over_time/over_time_model.dart';
import 'package:geoabsensi/app/data/remote/models/trip/trip_model.dart';
import 'package:geoabsensi/app/data/remote/models/visit/visit_model.dart';
import 'package:geoabsensi/infrastructure/dal/services/BreakTimeService.dart';
import 'package:geoabsensi/infrastructure/dal/services/OffDayService.dart';
import 'package:geoabsensi/infrastructure/dal/services/OverTimeService.dart';
import 'package:geoabsensi/infrastructure/dal/services/TripService.dart';
import 'package:geoabsensi/infrastructure/dal/services/VisitService.dart';
import 'package:get/get.dart';

class HistoryController extends GetxController {
  var breakTimeHistoryList = Rx<List<BreakTime>>([]);
  var breakTimeHistoryListSkeletonShow = true.obs;
  var breakTimeService = Get.find<BreakTimeService>();

  var overTimeHistoryList = Rx<List<OverTime>>([]);
  var overTimeListSkeletonShow = true.obs;
  var overTimeService = Get.find<OverTimeService>();

  var offDayHistoryList = Rx<List<OffDay>>([]);
  var offDayListSkeletonShow = true.obs;
  var offDayService = Get.find<OffDayService>();

  var tripHistoryList = Rx<List<Trip>>([]);
  var tripListSkeletonShow = true.obs;
  var tripService = Get.find<TripService>();

  var visitHistoryList = Rx<List<Visit>>([]);
  var visitListSkeletonShow = true.obs;
  var visitService = Get.find<VisitService>();

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    breakTimeService.breakTimeHistoryList.listen((onData) {
      breakTimeHistoryList.value = onData;
      breakTimeHistoryListSkeletonShow.value = false;

      breakTimeHistoryList.refresh();
      breakTimeHistoryListSkeletonShow.refresh();
    });

    breakTimeService.getHistory();

    overTimeService.overTimeHistoryList.listen((onData) {
      overTimeHistoryList.value = onData;
      overTimeListSkeletonShow.value = false;

      overTimeHistoryList.refresh();
      overTimeListSkeletonShow.refresh();
    });

    overTimeService.getHistory();

    offDayService.offDayHistoryList.listen((onData) {
      offDayHistoryList.value = onData;
      offDayListSkeletonShow.value = false;

      offDayHistoryList.refresh();
      offDayListSkeletonShow.refresh();
    });

    offDayService.getHistory();

    tripService.tripHistoryList.listen((onData) {
      tripHistoryList.value = onData;
      tripListSkeletonShow.value = false;

      tripHistoryList.refresh();
      tripListSkeletonShow.refresh();
    });

    tripService.getHistory();

    visitService.visitHistoryList.listen((onData) {
      visitHistoryList.value = onData;
      visitListSkeletonShow.value = false;

      visitHistoryList.refresh();
      visitListSkeletonShow.refresh();
    });

    visitService.getHistory();
  }
}
