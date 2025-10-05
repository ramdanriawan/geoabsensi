import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/cupertino.dart';
import 'package:geoabsensi/config.dart';
import 'package:geoabsensi/core/helpers/path_helper.dart';
import 'package:geoabsensi/core/helpers/util.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:image/image.dart' as img;
import 'package:pdf_manipulator/pdf_manipulator.dart';
import 'package:printing/printing.dart';
import 'package:http/http.dart' as http;

class ConvertService extends GetxService {
  RxBool openWhenDone = false.obs;
  static String openWhenDoneKey = "openWhenDone";
  RxBool clearWhenDone = true.obs;
  static String clearWhenDoneKey = "clearWhenDone";
  RxBool openDialogWhenDone = true.obs;
  static String openDialogWhenDoneKey = "openDialogWhenDone";

  setOpenWhenDone(bool value) {
    openWhenDone.value = value;

    GetStorage().write(openWhenDoneKey, value);
  }

  setClearWhenDone(bool value) {
    clearWhenDone.value = value;

    GetStorage().write(clearWhenDoneKey, value);
  }

  setOpenDialogWhenDone(bool value) {
    openDialogWhenDone.value = value;

    GetStorage().write(openDialogWhenDoneKey, value);
  }

  bool getOpenWhenDone() {
    var openWhenDoneFromStorage = GetStorage().read<bool>(openWhenDoneKey);

    if (openWhenDoneFromStorage == null) {
      setOpenWhenDone(openWhenDone.value);

      return openWhenDone.value;
    }

    openWhenDone.value = openWhenDoneFromStorage;

    return openWhenDone.value;
  }

  bool getClearWhenDone() {
    var clearWhenDoneFromStorage = GetStorage().read<bool>(clearWhenDoneKey);

    if (clearWhenDoneFromStorage == null) {
      setClearWhenDone(clearWhenDone.value);

      return clearWhenDone.value;
    }

    clearWhenDone.value = clearWhenDoneFromStorage;

    return clearWhenDone.value;
  }

  bool getOpenDialogWhenDone() {
    var openDialogWhenDoneFromStorage =
        GetStorage().read<bool>(openDialogWhenDoneKey);

    if (openDialogWhenDoneFromStorage == null) {
      setOpenDialogWhenDone(openDialogWhenDone.value);

      return openDialogWhenDone.value;
    }

    openDialogWhenDone.value = openDialogWhenDoneFromStorage;

    return openDialogWhenDone.value;
  }

  Future<File> convertImageFileAll(List<File> imageUploadedList,
      String? pathToSave, String outputFolder, PdfPageFormat pageFormatSelected,
      {Function(int index, File currentImage)? currentImageCallback}) async {
    final pdf = pw.Document();

    int i = 1;
    for (final imagePath in imageUploadedList) {
      var imageFile = File(imagePath.path);
      var imageBytes = await imageFile.readAsBytes();
      var imageDecoded = img.decodeImage(imageBytes);

      if (imageDecoded != null) {
        final pdfImage = pw.MemoryImage(imageBytes);

        if (currentImageCallback != null) {
          currentImageCallback(i, imageFile);
        }

        if (pageFormatSelected.height == 1 && pageFormatSelected.width == 1) {
          // height 1 and width 1 ini berarti sama dengan ukuran gambar
          pdf.addPage(
            pw.Page(
                pageFormat: PdfPageFormat(
                    pdfImage.width!.toDouble(), pdfImage.height!.toDouble()),
                // si client mita di samakan dengan ukuran gambar
                // pageFormat: getPdfPageFormat(),
                build: (pw.Context context) {
                  return pw.Center(
                      child: pw.Container(
                          child: pw.Image(
                    pdfImage,
                  )));
                }),
          );
        } else {
          pdf.addPage(
            pw.Page(
                pageFormat: pageFormatSelected,
                // si client mita di samakan dengan ukuran gambar
                // pageFormat: getPdfPageFormat(),
                build: (pw.Context context) {
                  return pw.Center(
                      child: pw.Container(
                          child: pw.Image(
                    pdfImage,
                  )));
                }),
          );
        }
      }

      i++;
    }

    // nama file pdf
    final outputFile = File('$pathToSave/$outputFolder.pdf');
    var pdfSave = await pdf.save();

    await outputFile.writeAsBytes(pdfSave);
    return outputFile;
  }

  Future<void> compressPdf(File pdfFile, double quality,
      {Function(String compressedPdfPath)? successCallback}) async {
    var compressedPdfPath = await PdfManipulator().pdfCompressor(
      params: PDFCompressorParams(
          pdfPath: pdfFile.path,
          imageQuality: (quality * 100).toInt(),
          imageScale: 1),
    );

    if (compressedPdfPath != null) {
      // tulis ulang ke folder tujuan, lalu delete yg udah di compress, supaya filee bisa di pakai lagi
      await File(pdfFile.path)
          .writeAsBytes(File(compressedPdfPath).readAsBytesSync());

      File(compressedPdfPath).deleteSync();

      if (successCallback != null) {
        successCallback(compressedPdfPath);
      }
    }
  }

  Future<void> encryptPdf(String password, File pdfFile,
      {bool isReplace = true,
      Function(String newPath)? successCallback}) async {
    String? encryptedPath = await PdfManipulator().pdfEncryption(
        params: PDFEncryptionParams(
            pdfPath: pdfFile.path,
            ownerPassword: password,
            userPassword: password,
            encryptionAES256: true));

    if (encryptedPath != null) {
      // tulis ulang ke folder tujuan, lalu delete yg udah di compress, supaya filee bisa di pakai lagi
      String newFilePath = pdfFile.path;
      if (isReplace) {
        File(encryptedPath).copySync(newFilePath);
        File(encryptedPath).deleteSync();
      } else {
        newFilePath = getNewFilePathForWatermark(pdfFile);
        File(encryptedPath).copySync(newFilePath);
        File(encryptedPath).deleteSync();
      }

      if (successCallback != null) {
        successCallback(newFilePath);
      }
    }
  }

  Future<void> decrypt(File pdfFile, String password,
      {bool isReplace = true,
      Function(String encryptedPdfPath)? successCallback,
      Function(Object object)? errorCallback}) async {
    String? dencryptedPdfPath = await PdfManipulator()
        .pdfDecryption(
            params: PDFDecryptionParams(
      pdfPath: pdfFile.path,
      password: password, // Set true to enable encryptionAES256 encryption.
    ))
        .catchError((err) {
      if (errorCallback != null) {
        errorCallback(err);
      }

      return null;
    });

    if (dencryptedPdfPath != null) {
      if (isReplace) {
        File(dencryptedPdfPath).copySync(pdfFile.path);
      }

      if (successCallback != null) {
        successCallback(dencryptedPdfPath);
      }
    }
  }

  Future<File?> convertUiImageToFile(ui.Image image, String fileName) async {
    // Step 1: Konversi ui.Image ke ByteData
    final ByteData? byteData =
        await image.toByteData(format: ui.ImageByteFormat.png);

    if (byteData == null) {
      return null;
    }

    // Step 2: Konversi ByteData ke Uint8List
    final Uint8List pngBytes = byteData.buffer.asUint8List();

    // Step 3: Dapatkan path untuk menyimpan file
    final Directory appDocDir = await getApplicationDocumentsDirectory();
    final String imagePath = '${appDocDir.path}/$fileName.png';

    // Step 4: Simpan Uint8List sebagai file
    final File imageFile = File(imagePath);
    await imageFile.writeAsBytes(pngBytes);

    return imageFile;
  }

  Future<File> convertUint8ListToFile(Uint8List data, String fileName) async {
    // Dapatkan direktori untuk menyimpan file
    Directory appDocDir = await getApplicationDocumentsDirectory();
    String filePath = '${appDocDir.path}/$fileName.png';

    // Buat File di path yang ditentukan
    File file = File(filePath);

    // Tulis Uint8List ke file
    await file.writeAsBytes(data);

    return file;
  }

  Future<List<File>> raster(File pdfFile) async {
    List<File> imageList = [];

    final pdfRaster = await Printing.raster(pdfFile.readAsBytesSync()).toList();

    for (var item in pdfRaster) {
      // var image = await item.toImage();
      // var imageFile =
      //     await convertUiImageToFile(image, DateTime.now().toString());

      var imageFile = await convertUint8ListToFile(
          await item.toPng(), DateTime.now().toString());
      imageList.add(imageFile);
    }

    return imageList;
  }

  Future<void> watermark(
      File pdfFile,
      String text,
      Color color,
      double fontSize,
      WatermarkLayer watermarkLayer,
      double opacity,
      PositionType positionType,
      {bool replaceSelected = false,
      Function(String newPath, bool isReplace)? successCallback,
      Function(String err)? errorCallback,
      File? decryptedPdfFile}) async {
    Future.delayed(Duration.zero, () async {
      String? watermarkedPdfPath = await PdfManipulator()
          .pdfWatermark(
        params: PDFWatermarkParams(
            pdfPath: decryptedPdfFile?.path ?? pdfFile.path,
            text: text,
            watermarkColor: color,
            fontSize: fontSize,
            watermarkLayer: watermarkLayer,
            opacity: opacity,
            positionType: positionType),
      )
          .catchError((err) {
        if (errorCallback != null) {
          errorCallback(err);
        }

        return null;
      });

      if (watermarkedPdfPath != null) {
        if (!replaceSelected) {
          var newPath = getNewFilePathForWatermark(pdfFile);
          File(watermarkedPdfPath).copySync(newPath);
          File(watermarkedPdfPath).delete();
          if (successCallback != null) {
            successCallback(newPath, replaceSelected);
          }
        } else {
          var newPath = pdfFile.path;
          File(watermarkedPdfPath).copySync(newPath);
          File(watermarkedPdfPath).delete();

          if (successCallback != null) {
            successCallback(newPath, replaceSelected);
          }
        }
      }

      // hapus file yang udah di decrypt karena udah di copy
      if (decryptedPdfFile != null) {
        decryptedPdfFile.deleteSync();
      }
    });
  }

  Future<File?> convertToDocx(File pdfFile) async {
    final uri = Uri.parse(ConfigEnvironments.getEnvironments()[
        'convertToDocxUrl']!); // Update with your IP address
    final request = http.MultipartRequest('POST', uri)
      ..files.add(await http.MultipartFile.fromPath('pdf', pdfFile.path));

    final response = await request.send();
    try {
      if (response.statusCode == 200) {
        final responseBody = await http.Response.fromStream(response);
        final responseJson = jsonDecode(responseBody.body);

        File downloadedDocx = await util
            .downloadFile(Uri.encodeFull(responseJson['data']['url']));

        // Provide feedback to user
        return downloadedDocx;
      }

      return null;
    } catch (error) {
      throw Exception(error);
    }
  }

  Future<File?> convertToPdf(File documentFile) async {
    final uri = Uri.parse(ConfigEnvironments.getEnvironments()[
        'convertToPdfUrl']!); // Update with your IP address
    final request = http.MultipartRequest('POST', uri)
      ..files.add(
          await http.MultipartFile.fromPath('document', documentFile.path));

    final response = await request.send();
    try {
      if (response.statusCode == 200) {
        final responseBody = await http.Response.fromStream(response);
        final responseJson = jsonDecode(responseBody.body);

        File downloadedDocx = await util
            .downloadFile(Uri.encodeFull(responseJson['data']['url']));

        // Provide feedback to user
        return downloadedDocx;
      }

      return null;
    } catch (error) {
      throw Exception(error);
    }
  }

  String getNewFilePathForWatermark(File file) =>
      "${withoutExtension(file.path)}_watermark_${DateTime.now().millisecondsSinceEpoch}${extension(file.path)}";

  Future<String> getNewFilePathForNewPdfDocument(File pdfFileConverted) async {
    return "${(await PathHelper.getDocumentsDirectory())!}/${basename(pdfFileConverted.path)}";
  }
}
