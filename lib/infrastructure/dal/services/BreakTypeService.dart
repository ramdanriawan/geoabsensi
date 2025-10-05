import 'package:geoabsensi/app/data/remote/models/break_type/break_type_model.dart';
import 'package:geoabsensi/app/data/remote/models/break_type/providers/break_type_provider.dart';
import 'package:geoabsensi/core/domain/entities/query_request_entity.dart';
import 'package:get/get.dart';

class BreakTypeService extends GetxService {
  late Rx<List<BreakType>> breakTypeList = Rx<List<BreakType>>([]);

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    breakTypeList = Rx<List<BreakType>>([]);

    getLastUpdate();
  }

  getLastUpdate() async {
    await BreakTypeProvider().findAll(QueryRequestDatatableEntity(start: 0, limit: 100)).then((either) {
      either.fold((ifLeft) {}, (ifRight) {
        breakTypeList.value = ifRight.data!;

        breakTypeList.refresh();
      });
    });
  }
}
