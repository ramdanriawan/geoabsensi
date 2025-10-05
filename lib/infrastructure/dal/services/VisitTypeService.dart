import 'package:geoabsensi/app/data/remote/models/visit_type/visit_type_model.dart';
import 'package:geoabsensi/app/data/remote/models/visit_type/providers/visit_type_provider.dart';
import 'package:geoabsensi/core/domain/entities/query_request_entity.dart';
import 'package:get/get.dart';

class VisitTypeService extends GetxService {
  late Rx<List<VisitType>> visitTypeList = Rx<List<VisitType>>([]);

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    visitTypeList = Rx<List<VisitType>>([]);

    getLastUpdate();
  }

  getLastUpdate() async {
    await VisitTypeProvider().findAll(QueryRequestDatatableEntity(start: 0, limit: 100)).then((either) {
      either.fold((ifLeft) {}, (ifRight) {
        visitTypeList.value = ifRight.data!;

        visitTypeList.refresh();
      });
    });
  }
}
