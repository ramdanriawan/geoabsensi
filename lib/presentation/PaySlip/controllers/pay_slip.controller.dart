import 'package:geoabsensi/app/data/remote/models/pay_slip/pay_slip_model.dart';
import 'package:geoabsensi/infrastructure/dal/services/PaySlipService.dart';
import 'package:geoabsensi/infrastructure/navigation/routes.dart';
import 'package:geoabsensi/presentation/PaySlip/PaySlipDetail/controllers/pay_slip_detail.controller.dart';
import 'package:get/get.dart';

class PaySlipController extends GetxController {
  //TODO: Implement PaySlipController

  RxBool paySlipSkeletonIsShow = true.obs;

  late RxList<PaySlip> paySlipList = RxList<PaySlip>([]);

  var paySlipService = Get.find<PaySlipService>();
  var paySlipDetailController = Get.put(PaySlipDetailController());

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    paySlipList.value = paySlipService.paySlipList;
    paySlipSkeletonIsShow.value = false;
    paySlipService.paySlipList.listen((newValue) {
      paySlipList.value = newValue;
      paySlipSkeletonIsShow.value = false;

      paySlipList.refresh();
      paySlipSkeletonIsShow.refresh();
    });
  }

  void goToDetail(PaySlip item) {
    paySlipDetailController.setPaySlipById(item.id!);

    Get.toNamed(Routes.PAY_SLIP_DETAIL);
  }
}
