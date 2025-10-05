import 'package:geoabsensi/app/data/remote/models/recape/providers/recape_provider.dart';
import 'package:geoabsensi/app/data/remote/models/recape/recape_model.dart';
import 'package:geoabsensi/core/domain/entities/query_request_entity.dart';
import 'package:geoabsensi/core/helpers/util.dart';
import 'package:get/get.dart';

class RecapeService extends GetxService {
  late Rx<Recape?> recape;
  late RxList<Recape> recapeList = RxList<Recape>([]);

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    recape = Rx<Recape?>(null);

    getLastUpdate();
  }

  getLastUpdate() async {
    await RecapeProvider().findOneByUserId().then((either) {
      either.fold((ifLeft) {}, (ifRight) {
        recape.value = ifRight.data!;

        recape.refresh();
      });
    });
  }

  Future<Recape?> findOneById(int id) async {
    Recape? recapeFinOne;
    await RecapeProvider().findOne(id).then((either) {
      either.fold((ifLeft) {
        Future.delayed(Duration(seconds: 1), () {
          util.showDialogOk(
              Get.context!, "alert".tr, ifLeft.data!.getErrorsString());
        });

        Get.close(0);
      }, (ifRight) {
        recapeFinOne = ifRight.data!;
      });
    });

    return recapeFinOne;
  }

  getAll() async {
    await RecapeProvider()
        .findAll(QueryRequestDatatableEntity(start: 0, limit: 10))
        .then((either) {
      either.fold((ifLeft) {}, (ifRight) {
        recapeList.clear();

        recapeList.addAll(ifRight.data!);

        recapeList.refresh();
      });
    });
  }
}
