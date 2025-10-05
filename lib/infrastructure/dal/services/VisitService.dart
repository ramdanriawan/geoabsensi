import 'package:geoabsensi/app/data/remote/models/visit/providers/visit_provider.dart';
import 'package:geoabsensi/app/data/remote/models/visit/visit_model.dart';
import 'package:geoabsensi/core/domain/entities/query_request_entity.dart';
import 'package:get/get.dart';

class VisitService extends GetxService {
  late Rx<Visit?> visit;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    visit = Rx<Visit?>(null);

    getLastUpdate();
  }

  getLastUpdate() async {
    await VisitProvider().findOneByUserId().then((either) {
      either.fold((ifLeft) {}, (ifRight) {
        visit.value = ifRight.data!;

        visit.refresh();
      });
    });
  }

  var visitHistoryList = Rx<List<Visit>>([]);
  var visitListSkeletonShow = true.obs;

  getHistory() async {
    await VisitProvider()
        .history(QueryRequestDatatableEntity(start: 0, limit: 50))
        .then((either) {
      either.fold((ifLeft) {}, (ifRight) {
        visitHistoryList.value.clear();

        visitHistoryList.value.addAll(ifRight.data!);
        visitListSkeletonShow.value = false;

        visitHistoryList.refresh();
        visitListSkeletonShow.refresh();
      });
    });
  }
}
