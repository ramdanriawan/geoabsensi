import 'package:flutter/material.dart';
import 'package:geoabsensi/infrastructure/theme/Sizing.dart';
import 'package:geoabsensi/presentation/PaySlip/PaySlipDetail/controllers/pay_slip_detail.controller.dart';
import 'package:geoabsensi/presentation/PaySlip/pay_slip_print.screen.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

class PaySlipDetailScreen extends StatefulWidget {
  const PaySlipDetailScreen({super.key});

  @override
  State<PaySlipDetailScreen> createState() => _PaySlipDetailScreenState();
}

class _PaySlipDetailScreenState extends State<PaySlipDetailScreen> {
  var paySlipDetailController = Get.put(PaySlipDetailController());
  SalarySlipPage salarySlipPageDefault = SalarySlipPage(
      slip: SalarySlip(
    id: 0,
    name: "---",
    position: "---",
    month: "---",
    status: "---",
    note: "---",
    basicSalary: 0,
    mealAllowance: 0,
    transportAllowance: 0,
    overtime: 0,
    bonus: 0,
    bpjsHealth: 0,
    bpjsEmployment: 0,
    tax: 0,
    penalty: 0,
  ));

  Rx<SalarySlipPage?> salarySlipPageDeetail = Rx<SalarySlipPage?>(null);

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    paySlipDetailController.paySlip.listen((onData) {
      salarySlipPageDeetail.value = SalarySlipPage(
          slip: SalarySlip(
        id: paySlipDetailController.paySlip.value!.id!,
        name: paySlipDetailController.paySlip.value!.user!.name!,
        position:
            paySlipDetailController.paySlip.value!.user!.employee!.title!.name!,
        month: paySlipDetailController.paySlip.value!.periodStart!,
        status: paySlipDetailController.paySlip.value!.status!,
        note: paySlipDetailController.paySlip.value!.note!,
        basicSalary: paySlipDetailController.paySlip.value!.basicSalary!,
        mealAllowance: paySlipDetailController.paySlip.value!.mealAllowance!,
        transportAllowance:
            paySlipDetailController.paySlip.value!.transportAllowance!,
        overtime: paySlipDetailController.paySlip.value!.overTimePay!,
        bonus: paySlipDetailController.paySlip.value!.bonus!,
        bpjsHealth:
            paySlipDetailController.paySlip.value!.deductionBpjsKesehatan!,
        bpjsEmployment: paySlipDetailController
            .paySlip.value!.deductionBpjsKetenagakerjaan!,
        tax: paySlipDetailController.paySlip.value!.deductionPph21!,
        penalty: paySlipDetailController.paySlip.value!.deductionLateOrLeave!,
      ));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Obx(
              () => Skeletonizer(
                  enabled: paySlipDetailController.paySlipSkeletonIsShow.value,
                  child: salarySlipPageDeetail.value == null
                      ? salarySlipPageDefault
                      : salarySlipPageDeetail.value!),
            ),
            SizedBox(
              height: Sizing.h8px,
            ),
            ElevatedButton(
                onPressed: () {
                  if (salarySlipPageDeetail.value != null) {
                    generateSalarySlipPdf(salarySlipPageDeetail.value!.slip);
                  }
                },
                child: Text("Print"))
          ],
        ),
      ),
    );
  }
}

class SalarySlipPage extends StatelessWidget {
  final SalarySlip slip;

  const SalarySlipPage({super.key, required this.slip});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          _buildInfoRow('Nama', slip.name),
          _buildInfoRow('Jabatan', slip.position),
          _buildInfoRow('Periode', slip.month),
          _buildInfoRow('Status', slip.status),
          _buildInfoRow('Note', slip.note),
          SizedBox(height: 16),
          Divider(),
          _buildSectionTitle('Pendapatan'),
          _buildInfoRow('Gaji Pokok', _formatRupiah(slip.basicSalary)),
          _buildInfoRow('Tunjangan Makan', _formatRupiah(slip.mealAllowance)),
          _buildInfoRow(
              'Tunjangan Transport', _formatRupiah(slip.transportAllowance)),
          _buildInfoRow('Lembur', _formatRupiah(slip.overtime)),
          _buildInfoRow('Bonus', _formatRupiah(slip.bonus)),
          Divider(),
          _buildInfoRow('Total Pendapatan', _formatRupiah(slip.totalIncome),
              isBold: true),
          SizedBox(height: 12),
          _buildSectionTitle('Potongan'),
          _buildInfoRow('BPJS Kesehatan', _formatRupiah(slip.bpjsHealth)),
          _buildInfoRow(
              'BPJS Ketenagakerjaan', _formatRupiah(slip.bpjsEmployment)),
          _buildInfoRow('PPh 21', _formatRupiah(slip.tax)),
          _buildInfoRow('Telat/Cuti', _formatRupiah(slip.penalty)),
          Divider(),
          _buildInfoRow('Total Potongan', _formatRupiah(slip.totalDeduction),
              isBold: true),
          SizedBox(height: 12),
          Divider(thickness: 2),
          _buildInfoRow('Gaji Diterima', _formatRupiah(slip.netSalary),
              isBold: true, fontSize: 18),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(title,
          style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.blueGrey)),
    );
  }

  Widget _buildInfoRow(String label, String value,
      {bool isBold = false, double fontSize = 14}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: isBold ? FontWeight.bold : null)),
          Text(value,
              style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: isBold ? FontWeight.bold : null)),
        ],
      ),
    );
  }

  String _formatRupiah(num value) {
    return 'Rp ${value.toStringAsFixed(0).replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (match) => '.')}';
  }
}

class SalarySlip {
  final int id;
  final String name;
  final String position;
  final String month;
  final String status;
  final String note;

  final int basicSalary;
  final int mealAllowance;
  final int transportAllowance;
  final int overtime;
  final int bonus;

  final int bpjsHealth;
  final int bpjsEmployment;
  final int tax;
  final int penalty;

  SalarySlip({
    required this.id,
    required this.name,
    required this.position,
    required this.month,
    required this.status,
    required this.note,
    required this.basicSalary,
    required this.mealAllowance,
    required this.transportAllowance,
    required this.overtime,
    required this.bonus,
    required this.bpjsHealth,
    required this.bpjsEmployment,
    required this.tax,
    required this.penalty,
  });

  int get totalIncome =>
      basicSalary + mealAllowance + transportAllowance + overtime + bonus;

  int get totalDeduction => bpjsHealth + bpjsEmployment + tax + penalty;

  int get netSalary => totalIncome - totalDeduction;
}
