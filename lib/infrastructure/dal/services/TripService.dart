import 'package:geoabsensi/app/data/remote/models/trip/providers/trip_provider.dart';
import 'package:geoabsensi/app/data/remote/models/trip/trip_model.dart';
import 'package:geoabsensi/core/domain/entities/query_request_entity.dart';
import 'package:get/get.dart';

class TripService extends GetxService {
  late Rx<Trip?> trip;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    trip = Rx<Trip?>(null);

    getLastUpdate();
  }

  getLastUpdate() async {
    await TripProvider().findOneByUserId().then((either) {
      either.fold((ifLeft) {}, (ifRight) {
        trip.value = ifRight.data!;

        trip.refresh();
      });
    });
  }


  var tripHistoryList = Rx<List<Trip>>([]);
  var tripListSkeletonShow = true.obs;

  getHistory() async {
    await TripProvider()
        .history(QueryRequestDatatableEntity(start: 0, limit: 50))
        .then((either) {
      either.fold((ifLeft) {}, (ifRight) {
        tripHistoryList.value.clear();

        tripHistoryList.value.addAll(ifRight.data!);
        tripListSkeletonShow.value = false;

        tripHistoryList.refresh();
        tripListSkeletonShow.refresh();
      });
    });
  }
}
