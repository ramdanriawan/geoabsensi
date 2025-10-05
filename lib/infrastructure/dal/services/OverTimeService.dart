import 'package:geoabsensi/app/data/remote/models/over_time/over_time_model.dart';
import 'package:geoabsensi/app/data/remote/models/over_time/providers/over_time_provider.dart';
import 'package:geoabsensi/core/domain/entities/query_request_entity.dart';
import 'package:get/get.dart';

class OverTimeService extends GetxService {
  late Rx<OverTime?> overTime;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    overTime = Rx<OverTime?>(null);

    getLastUpdate();
  }

  getLastUpdate() async {
    await OverTimeProvider().findOneByUserId().then((either) {
      either.fold((ifLeft) {}, (ifRight) {
        overTime.value = ifRight.data!;

        overTime.refresh();
      });
    });
  }


  var overTimeHistoryList = Rx<List<OverTime>>([]);
  var overTimeListSkeletonShow = true.obs;

  getHistory() async {
    await OverTimeProvider()
        .history(QueryRequestDatatableEntity(start: 0, limit: 50))
        .then((either) {
      either.fold((ifLeft) {}, (ifRight) {
        overTimeHistoryList.value.clear();

        overTimeHistoryList.value.addAll(ifRight.data!);
        overTimeListSkeletonShow.value = false;

        overTimeHistoryList.refresh();
        overTimeListSkeletonShow.refresh();
      });
    });
  }
}
