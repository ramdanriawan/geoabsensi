import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';
import 'package:geoabsensi/core/helpers/util.dart';
import 'package:geoabsensi/infrastructure/theme/sizing.dart';
import 'package:http/http.dart' as http;

class PdfToWordConverter extends StatefulWidget {
  const PdfToWordConverter({super.key});

  @override
  _PdfToWordConverterState createState() => _PdfToWordConverterState();
}

class _PdfToWordConverterState extends State<PdfToWordConverter> {
  File? _file;
  bool _isUploading = false;

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result != null) {
      setState(() {
        _file = File(result.files.single.path!);
      });
    }
  }

  Future<void> _uploadFile() async {
    if (_file == null) return;

    setState(() {
      _isUploading = true;
    });

    const host = 'http://192.168.187.129:3000';
    final uri = Uri.parse('$host/convert'); // Update with your IP address
    final request = http.MultipartRequest('POST', uri)
      ..files.add(await http.MultipartFile.fromPath('pdf', _file!.path));

    try {
      final response = await request.send();
      if (response.statusCode == 200) {
        final responseBody = await http.Response.fromStream(response);
        final responseJson = jsonDecode(responseBody.body);

        File downloadedDocx = await util.downloadFile(responseJson['data']['url']);

        // Provide feedback to user
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text('download_ready'.tr),
            content: Text('file_has_been_successfully_converted'.tr),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  // OpenFile.open(downloadedDocx.path); // Open the converted file
                  util.openFileWithDefaultApplication(downloadedDocx.path);
                },
                child: Text('open_file'.tr),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text('ok'.tr),
              ),
            ],
          ),
        );
      } else {
        util.showToast('${"upload_failed_with_status".tr}: ${response.statusCode}');
      }
    } catch (e) {
      util.showToast('${"error".tr}: $e');
    }

    setState(() {
      _isUploading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('upload_pdf'.tr),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _file != null
                ? Text('${"selected_file".tr}: ${_file!.path}')
                : Text('no_file_selected'.tr),
            SizedBox(height: Sizing.h20px),
            ElevatedButton(
              onPressed: _pickFile,
              child: Text('pick_pdf_file'.tr),
            ),
            SizedBox(height: Sizing.h20px),
            ElevatedButton(
              onPressed: _uploadFile,
              child: _isUploading
                  ? const CircularProgressIndicator()
                  : Text('upload_file'.tr),
            ),
          ],
        ),
      ),
    );
  }
}
