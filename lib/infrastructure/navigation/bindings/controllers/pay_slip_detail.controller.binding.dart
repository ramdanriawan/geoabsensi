import 'package:get/get.dart';

import '../../../../presentation/PaySlip/PaySlipDetail/controllers/pay_slip_detail.controller.dart';

class PaySlipDetailControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PaySlipDetailController>(
      () => PaySlipDetailController(),
    );
  }
}
