import 'package:flutter/services.dart' show rootBundle;
import 'package:geoabsensi/presentation/screens.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

Future<void> generateSalarySlipPdf(SalarySlip slip) async {
  final pdf = pw.Document();

  // Optional: load logo
  final logoBytes = await rootBundle.load('assets/logo.png'); // ganti dengan path logo kamu
  final logoImage = pw.MemoryImage(logoBytes.buffer.asUint8List());

  pdf.addPage(
    pw.Page(
      margin: const pw.EdgeInsets.all(24),
      build: (context) {
        return pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            // Header
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Image(logoImage, height: 50),
                pw.Text('Slip Gaji', style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold)),
              ],
            ),
            pw.SizedBox(height: 8),
            pw.Divider(),

            // Informasi Pegawai
            pw.SizedBox(height: 16),
            pw.Text('Nama: ${slip.name}'),
            pw.Text('Jabatan: ${slip.position}'),
            pw.Text('Periode: ${slip.month}'),
            pw.Text('Status: ${slip.status}'),
            pw.Text('Note: ${slip.note}'),

            pw.SizedBox(height: 24),

            // Pendapatan
            _sectionTitle('Pendapatan'),
            _entry('Gaji Pokok', slip.basicSalary),
            _entry('Tunjangan Makan', slip.mealAllowance),
            _entry('Tunjangan Transport', slip.transportAllowance),
            _entry('Lembur', slip.overtime),
            _entry('Bonus', slip.bonus),
            _totalEntry('Total Pendapatan', slip.totalIncome),

            pw.SizedBox(height: 16),

            // Potongan
            _sectionTitle('Potongan'),
            _entry('BPJS Kesehatan', slip.bpjsHealth),
            _entry('BPJS Ketenagakerjaan', slip.bpjsEmployment),
            _entry('PPh 21', slip.tax),
            _entry('Telat/Cuti', slip.penalty),
            _totalEntry('Total Potongan', slip.totalDeduction),

            pw.Divider(thickness: 1.5),
            pw.SizedBox(height: 8),

            // Gaji Bersih
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text('Gaji Diterima:', style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold)),
                pw.Text(_rp(slip.netSalary), style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold)),
              ],
            ),

            pw.Spacer(),

            // Tanda tangan dan QR Code
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Column(
                  children: [
                    pw.Text('Dibuat oleh HRD'),
                    pw.SizedBox(height: 40),
                    pw.Text('(TTD)'),
                  ],
                ),
                // pw.BarcodeWidget(
                //   barcode: pw.Barcode.qrCode(),
                //   data: 'https://perusahaan.com/slipgaji/${slip.id}', // Ganti sesuai ID / link
                //   width: 60,
                //   height: 60,
                // ),
              ],
            ),
          ],
        );
      },
    ),
  );

  // Tampilkan Print Preview
  await Printing.layoutPdf(onLayout: (format) async => pdf.save());
}

pw.Widget _sectionTitle(String title) => pw.Padding(
  padding: const pw.EdgeInsets.symmetric(vertical: 8),
  child: pw.Text(title, style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
);

pw.Widget _entry(String label, int value) => pw.Row(
  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
  children: [
    pw.Text(label),
    pw.Text(_rp(value)),
  ],
);

pw.Widget _totalEntry(String label, int value) => pw.Padding(
  padding: const pw.EdgeInsets.only(top: 4),
  child: pw.Row(
    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
    children: [
      pw.Text(label, style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
      pw.Text(_rp(value), style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
    ],
  ),
);

String _rp(int value) {
  return 'Rp ${value.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (m) => '.')}';
}
