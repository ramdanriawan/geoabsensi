import 'package:geoabsensi/app/data/remote/models/pay_slip/pay_slip_model.dart';
import 'package:geoabsensi/infrastructure/dal/services/PaySlipService.dart';
import 'package:get/get.dart';

class PaySlipDetailController extends GetxController {
  //TODO: Implement PaySlipController

  RxBool paySlipSkeletonIsShow = true.obs;
  late Rx<PaySlip?> paySlip = Rx<PaySlip?>(null);

  var paySlipService = Get.find<PaySlipService>();

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  void setPaySlipById(int id) {
    paySlipService.findOneById(id).then((newValue) {
      paySlip.value = newValue;
      paySlipSkeletonIsShow.value = false;

      paySlip.refresh();
      paySlipSkeletonIsShow.refresh();
    });

  }
}
