import 'package:get/get.dart';

import '../../../../presentation/PaySlip/controllers/pay_slip.controller.dart';

class PaySlipControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PaySlipController>(
      () => PaySlipController(),
    );
  }
}
