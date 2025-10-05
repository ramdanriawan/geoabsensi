import 'package:geoabsensi/app/data/remote/models/off_type/off_type_model.dart';
import 'package:geoabsensi/app/data/remote/models/off_type/providers/off_type_provider.dart';
import 'package:geoabsensi/core/domain/entities/query_request_entity.dart';
import 'package:get/get.dart';

class OffTypeService extends GetxService {
  late Rx<List<OffType>> offTypeList = Rx<List<OffType>>([]);

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    offTypeList = Rx<List<OffType>>([]);

    getLastUpdate();
  }

  getLastUpdate() async {
    await OffTypeProvider().findAll(QueryRequestDatatableEntity(start: 0, limit: 100)).then((either) {
      either.fold((ifLeft) {}, (ifRight) {
        offTypeList.value = ifRight.data!;

        offTypeList.refresh();
      });
    });
  }
}
