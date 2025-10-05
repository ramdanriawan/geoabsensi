import 'package:geoabsensi/app/data/remote/models/pay_slip/pay_slip_model.dart';
import 'package:geoabsensi/app/data/remote/models/pay_slip/providers/pay_slip_provider.dart';
import 'package:geoabsensi/core/domain/entities/query_request_entity.dart';
import 'package:geoabsensi/core/helpers/util.dart';
import 'package:get/get.dart';

class PaySlipService extends GetxService {
  late Rx<PaySlip?> paySlip;
  late RxList<PaySlip> paySlipList = RxList<PaySlip>([]);

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    paySlip = Rx<PaySlip?>(null);

    getLastUpdate();
    getAll();
  }

  getLastUpdate() async {
    await PaySlipProvider().findOneByUserId().then((either) {
      either.fold((ifLeft) {}, (ifRight) {
        paySlip.value = ifRight.data!;

        paySlip.refresh();
      });
    });
  }

  Future<PaySlip?> findOneById(int id) async {
    PaySlip? paySlipFinOne;
    await PaySlipProvider().findOne(id).then((either) {
      either.fold((ifLeft) {
        Future.delayed(Duration(seconds: 1), () {
          util.showDialogOk(
              Get.context!, "alert".tr, ifLeft.data!.getErrorsString());
        });

        Get.close(0);
      }, (ifRight) {
        paySlipFinOne = ifRight.data!;
      });
    });

    return paySlipFinOne;
  }

  getAll() async {
    await PaySlipProvider()
        .findAll(QueryRequestDatatableEntity(start: 0, limit: 10))
        .then((either) {
      either.fold((ifLeft) {}, (ifRight) {
        paySlipList.clear();

        paySlipList.addAll(ifRight.data!);

        paySlipList.refresh();
      });
    });
  }
}
