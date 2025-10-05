import 'package:geoabsensi/app/data/remote/models/trip_type/trip_type_model.dart';
import 'package:geoabsensi/app/data/remote/models/trip_type/providers/trip_type_provider.dart';
import 'package:geoabsensi/core/domain/entities/query_request_entity.dart';
import 'package:get/get.dart';

class TripTypeService extends GetxService {
  late Rx<List<TripType>> tripTypeList = Rx<List<TripType>>([]);

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    tripTypeList = Rx<List<TripType>>([]);

    getLastUpdate();
  }

  getLastUpdate() async {
    await TripTypeProvider().findAll(QueryRequestDatatableEntity(start: 0, limit: 100)).then((either) {
      either.fold((ifLeft) {}, (ifRight) {
        tripTypeList.value = ifRight.data!;

        tripTypeList.refresh();
      });
    });
  }
}
