import 'package:geoabsensi/app/data/remote/models/over_type/over_type_model.dart';
import 'package:geoabsensi/app/data/remote/models/over_type/providers/over_type_provider.dart';
import 'package:geoabsensi/core/domain/entities/query_request_entity.dart';
import 'package:get/get.dart';

class OverTypeService extends GetxService {
  late Rx<List<OverType>> overTypeList = Rx<List<OverType>>([]);

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    overTypeList = Rx<List<OverType>>([]);

    getLastUpdate();
  }

  getLastUpdate() async {
    await OverTypeProvider().findAll(QueryRequestDatatableEntity(start: 0, limit: 100)).then((either) {
      either.fold((ifLeft) {}, (ifRight) {
        overTypeList.value = ifRight.data!;

        overTypeList.refresh();
      });
    });
  }
}
