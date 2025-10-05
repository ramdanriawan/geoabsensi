import 'package:geoabsensi/app/data/remote/models/off_day/off_day_model.dart';
import 'package:geoabsensi/app/data/remote/models/off_day/providers/off_day_provider.dart';
import 'package:geoabsensi/core/domain/entities/query_request_entity.dart';
import 'package:get/get.dart';

class OffDayService extends GetxService {
  late Rx<OffDay?> offDay;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    offDay = Rx<OffDay?>(null);

    getLastUpdate();
  }

  getLastUpdate() async {
    await OffDayProvider().findOneByUserId().then((either) {
      either.fold((ifLeft) {}, (ifRight) {
        offDay.value = ifRight.data!;

        offDay.refresh();
      });
    });
  }


  var offDayHistoryList = Rx<List<OffDay>>([]);
  var offDayListSkeletonShow = true.obs;

  getHistory() async {
    await OffDayProvider()
        .history(QueryRequestDatatableEntity(start: 0, limit: 50))
        .then((either) {
      either.fold((ifLeft) {}, (ifRight) {
        offDayHistoryList.value.clear();

        offDayHistoryList.value.addAll(ifRight.data!);
        offDayListSkeletonShow.value = false;

        offDayHistoryList.refresh();
        offDayListSkeletonShow.refresh();
      });
    });
  }
}
