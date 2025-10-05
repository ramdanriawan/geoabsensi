import 'package:geoabsensi/app/data/remote/models/break_time/break_time_model.dart';
import 'package:geoabsensi/app/data/remote/models/break_time/providers/break_time_provider.dart';
import 'package:geoabsensi/core/domain/entities/query_request_entity.dart';
import 'package:get/get.dart';

class BreakTimeService extends GetxService {
  late Rx<BreakTime?> breakTime;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    breakTime = Rx<BreakTime?>(null);

    getLastUpdate();
  }

  getLastUpdate() async {
    await BreakTimeProvider().findOneByUserId().then((either) {
      either.fold((ifLeft) {}, (ifRight) {
        breakTime.value = ifRight.data!;

        breakTime.refresh();
      });
    });
  }

  var breakTimeHistoryList = Rx<List<BreakTime>>([]);
  var breakTimeListSkeletonShow = true.obs;

  getHistory() async {
    await BreakTimeProvider()
        .history(QueryRequestDatatableEntity(start: 0, limit: 50))
        .then((either) {
      either.fold((ifLeft) {}, (ifRight) {
        breakTimeHistoryList.value.clear();

        breakTimeHistoryList.value.addAll(ifRight.data!);
        breakTimeListSkeletonShow.value = false;

        breakTimeHistoryList.refresh();
        breakTimeListSkeletonShow.refresh();
      });
    });
  }
}
