import 'package:flutter/material.dart';
import 'package:geoabsensi/core/widgets/CustomNoDataScreen.dart';
import 'package:geoabsensi/presentation/PaySlip/controllers/pay_slip.controller.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

class PaySlipScreen extends StatefulWidget {
  const PaySlipScreen({super.key});

  @override
  State<PaySlipScreen> createState() => _PaySlipScreenState();
}

class _PaySlipScreenState extends State<PaySlipScreen> {
  var paySlipController = Get.put(PaySlipController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: Obx(
        () => paySlipController.paySlipList.isEmpty
            ? CustomNoDataScreen(
                title: "no_data".tr, subtitle: "no_updated_data_here".tr)
            : Skeletonizer(
                enabled: paySlipController.paySlipSkeletonIsShow.value,
                child: ListView.builder(
                  itemCount: paySlipController.paySlipList.length,
                  itemBuilder: (context, index) {
                    var item = paySlipController.paySlipList[index];

                    return GestureDetector(
                      onTap: () {
                        paySlipController.goToDetail(item);
                      },
                      child: Card(
                        margin:
                            EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: ListTile(
                          leading: Icon(Icons.attach_money),
                          title: Text(item.periodStartHuman!),
                          subtitle: Text(
                              '${'net_salary'.tr}: ${item.netSalaryString}'),
                        ),
                      ),
                    );
                  },
                ),
              ),
      ),
    );
  }
}
