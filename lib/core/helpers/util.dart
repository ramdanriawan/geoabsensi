import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:math' as dartMath;
import 'dart:typed_data';

import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:dio/dio.dart';
import 'package:geoabsensi/config.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart';
import 'package:geoabsensi/infrastructure/theme/sizing.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';
import 'package:geolocator/geolocator.dart';

import 'package:path_provider/path_provider.dart';
import 'package:get/get.dart';
import 'package:open_file_safe_plus/open_file_safe_plus.dart';
import 'package:intl/intl.dart';
import 'package:jiffy/jiffy.dart';
import 'package:responsive_screen_utils/responsive_screen_size_extension.dart';
import 'package:share_plus/share_plus.dart';
import 'package:transparent_image/transparent_image.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:image_picker/image_picker.dart';

import "package:path/path.dart";

class util {
  static String errors = "";

  static void printEncode(Object object) {
    log(jsonEncode(object));
  }

  static dynamic dividedNumberByThousand(dynamic number) {
    return (BigInt.parse(number.toString().replaceFirst(".0", "")) /
            BigInt.parse(1000.toString()))
        .floor();
  }

  static dynamic dividedNumberByMillion(dynamic number) {
    return (BigInt.parse(number.toString().replaceFirst(".0", "")) /
        BigInt.parse(1000000.toString()));
  }

  static dynamic getPriceInK(dynamic number) {
    return dividedNumberByThousand(number) + "K";
  }

  static String moneyChanger(double value, {String? customLabel}) {
    return NumberFormat.currency(
            name: customLabel ?? 'Rp', decimalDigits: 0, locale: 'id')
        .format(value.round());
  }

  static String prettyJson(dynamic json) {
    var spaces = ' ' * 4;
    var encoder = JsonEncoder.withIndent(spaces);
    return encoder.convert(json);
  }

  static dynamic showDialogOk(
      BuildContext context, String title, String message,
      {alignment = Alignment.center}) async {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        final theme = Theme.of(context);

        return Dialog(
          backgroundColor: Colors.white,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
          insetPadding:
              const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Icon at top
                Container(
                  decoration: BoxDecoration(
                    color: Colors.amber[100],
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(16),
                  child: const Icon(Icons.warning_amber_rounded,
                      color: Colors.orange, size: 48),
                ),

                const SizedBox(height: 20),

                // Title
                Text(
                  title,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 12),

                // Content
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),

                const SizedBox(height: 24),

                // Buttons
                Row(
                  children: [
                    // Cancel

                    // OK
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: () => Navigator.pop(context, false),
                        child: Text('yes'.tr),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );

    return showDialog(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        alignment: alignment,
        title: Text(title),
        scrollable: true,
        content: Text(message),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(context, 'OK'),
            child: Text(
              'OK',
              style: AppTextStyles.bodyMediumRegular,
            ),
          ),
        ],
      ),
    );
  }

  static dynamic showDialogOkCancel(
      BuildContext context, String title, String message, VoidCallback action,
      {AlignmentGeometry? alignment = Alignment.center}) async {
    final colorScheme = Theme.of(context).colorScheme;

    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        final theme = Theme.of(context);

        return Dialog(
          backgroundColor: Colors.white,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
          insetPadding:
              const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Icon at top
                Container(
                  decoration: BoxDecoration(
                    color: Colors.amber[100],
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(16),
                  child: const Icon(Icons.warning_amber_rounded,
                      color: Colors.orange, size: 48),
                ),

                const SizedBox(height: 20),

                // Title
                Text(
                  title,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 12),

                // Content
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),

                const SizedBox(height: 24),

                // Buttons
                Row(
                  children: [
                    // Cancel
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.grey),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: () => Navigator.pop(context, false),
                        child: Text(
                          'cancel'.tr,
                          style:
                              TextStyle(color: AppColors.primaryTheme.shade900),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    // OK
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: action,
                        child: Text('yes'.tr),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );

    return showDialog(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        alignment: alignment,
        title: Text(title),
        content: Text(message),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(context, 'cancel'.tr),
            child: Text('no'.tr, style: AppTextStyles.bodyMediumRegular),
          ),
          TextButton(
            onPressed: action,
            child: Text('yes'.tr, style: AppTextStyles.bodyMediumRegular),
          ),
        ],
      ),
    );
  }

  static Future<void> showDialogKontakAdminTutup(
      BuildContext context, String title, String message, VoidCallback action,
      {AlignmentGeometry? alignment = Alignment.center}) async {
    return showDialog(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        alignment: alignment,
        title: Text(title),
        content: Text(message),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(context, 'cancel'.tr),
            child: Text('close'.tr, style: AppTextStyles.bodyMediumRegular),
          ),
          TextButton(
            onPressed: action,
            child: Text('contact_admin'.tr,
                style: AppTextStyles.bodyMediumRegular),
          ),
        ],
      ),
    );
  }

  static Future<void> showDialogUbahKontakAdmin(
      BuildContext context,
      String title,
      String message,
      VoidCallback actionUbah,
      VoidCallback actionKontakAdmin,
      {AlignmentGeometry? alignment = Alignment.center}) async {
    return showDialog(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        alignment: alignment,
        title: Text(title),
        content: Text(message),
        actions: <Widget>[
          TextButton(
            onPressed: actionUbah,
            child: Text('change'.tr, style: AppTextStyles.bodyMediumRegular),
          ),
          TextButton(
            onPressed: actionKontakAdmin,
            child: Text('contact_admin'.tr,
                style: AppTextStyles.bodyMediumRegular),
          ),
        ],
      ),
    );
  }

  static Future<void> shareFile(String outputFilePath) async {
    List<XFile> xFileList = [];
    XFile xFile = XFile(outputFilePath);
    xFileList.add(xFile);

    Share.shareXFiles(xFileList);
  }

  static String toIdr(double value) {
    final currencyFormatter =
        NumberFormat.currency(locale: 'ID', decimalDigits: 0, symbol: "IDR ");

    return currencyFormatter.format(value);
  }

  static String toIdrDecimal2(double value) {
    final currencyFormatter =
        NumberFormat.currency(locale: 'ID', decimalDigits: 2, symbol: "IDR ");

    return currencyFormatter.format(value).replaceFirst(",00", "");
  }

  static String toIdrDecimal2Jt(double value) {
    final currencyFormatter =
        NumberFormat.currency(locale: 'ID', decimalDigits: 2, symbol: "IDR ");

    return currencyFormatter.format(value).replaceFirst(",00", "");
  }

  static String toIdrDecimal2JtWithoutIdr(num value) {
    final currencyFormatter =
        NumberFormat.currency(locale: 'ID', decimalDigits: 2, symbol: " ");

    var keterangan = "";
    var uang = "";
    if (value < 1000000) {
      keterangan = "RB";

      value = value / 1000;
    } else if (value < 1000000000) {
      keterangan = "JT";
      value = value / 1000000;
    } else if (value < 1000000000000) {
      keterangan = "M";
      value = value / 1000000000;
    } else if (value < 1000000000000000) {
      keterangan = "T";
      value = value / 1000000000000;
    }

    return (currencyFormatter.format(value) + keterangan)
        .replaceFirst(",00", "");
  }

  static String getDayMonth(String tanggal) {
    var tanggalFormat = DateFormat("dd MMMM", "ID_ID")
        .format(DateFormat("yyyy-MM-dd").parse(tanggal));

    return tanggalFormat.toString();
  }

  static String getMonthDateYear(String tanggal) {
    var tanggalFormat = DateFormat("MMM dd, yyyy", "ID_ID")
        .format(DateFormat("yyyy-MM-dd").parse(tanggal));

    return tanggalFormat.toString();
  }

  static String getHours(String tanggal) {
    var tanggalFormat = DateFormat("MMM dd, yyyy", "ID_ID")
        .format(DateFormat("yyyy-MM-dd").parse(tanggal));

    return tanggalFormat.toString();
  }

  static String getDateInTimeAgo(String date) {
    var tanggalFormat = Jiffy.parse(date).fromNow();

    var newTanggal = tanggalFormat
        .toString()
        .replaceFirst("in a day", "Dalam 1 hari")
        .replaceFirst("in ", "")
        .replaceFirst("a minute", "Semenit")
        .replaceFirst("a minutes", "Semenit")
        .replaceFirst("ago", "Lalu")
        .replaceFirst("minutes", "Menit")
        .replaceFirst("minute", "Menit")
        .replaceFirst("seconds", "Detik")
        .replaceFirst("second", "Detik")
        .replaceFirst("hours", "Jam")
        .replaceFirst("hour", "Jam")
        .replaceFirst("days", "Hari")
        .replaceFirst("day", "Hari")
        .replaceFirst("weeks", "Minggu")
        .replaceFirst("week", "Minggu")
        .replaceFirst("months", "Bulan")
        .replaceFirst("month", "Bulan")
        .replaceFirst("years", "Tahun")
        .replaceFirst("year", "Tahun")
        .replaceFirst("a ", "Sekitar ")
        .replaceFirst("few", "Bbrp")
        .replaceFirst("an jam lalu", "1 Jam lalu")
        .replaceFirst("Sekitar Hari", "Sekitar 1 hari")
        .replaceFirst("Sekitar Minggu", "Sekitar 1 minggu")
        .replaceFirst("Sekitar Bulan", "Sekitar 1 bulan")
        .replaceFirst("Sekitar Tahun", "Sekitar 1 tahun");

    return newTanggal.toString();
  }

  static DecorationImage decorationImage(String image) {
    return DecorationImage(
        fit: BoxFit.cover,
        image: FadeInImage.assetNetwork(
            fit: BoxFit.cover,
            placeholder: kTransparentImage.toString(),
            image: image,
            imageErrorBuilder:
                (BuildContext context, Object object, StackTrace? stackTrace) {
              return Image.asset("assets/images/no_image_available.png");
            }).image);
  }

  static void showToast(String msg) {
    Fluttertoast.showToast(
        msg: msg,
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.TOP,
        timeInSecForIosWeb: 1,
        fontSize: Sizing.f16px);
  }

  static Future<File?> pickImage(BuildContext context) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      // allowedExtensions: ['jpg', 'png', 'jpeg', 'JPG', 'PNG', 'JPEG']
    );

    if (result != null) {
      PlatformFile file = result.files.first;

      if (!file.extension!.contains(RegExp(r'jpg|png|jpeg|JPG|PNG|JPEG'))) {
        Get.defaultDialog(
          contentPadding: EdgeInsets.all(20.0.h),
          titlePadding: EdgeInsets.all(20.0.h),
          barrierDismissible: true,
          content: Container(
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                    child: Text(
                  "File yang diupload harus berupa gambar",
                  textAlign: TextAlign.center,
                ))
              ],
            ),
          ),
          title: "Kesalahan!",
        );

        return null;
      }

      if (file.size > 5000000) {
        Get.defaultDialog(
          contentPadding: EdgeInsets.all(20.0.h),
          titlePadding: EdgeInsets.all(20.0.h),
          barrierDismissible: true,
          content: Container(
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                    child: Text(
                  "File yang diupload maksimal adalah 5Mb",
                  textAlign: TextAlign.center,
                ))
              ],
            ),
          ),
          title: "Terjadi Kesalahan!",
        );

        Future.delayed(const Duration(seconds: 2), () {
          if (Get.isDialogOpen!) {
            Navigator.pop(context);
          }
        });

        return null;
      }

      return File(result.files.first.path!);
    } else {
      return null;
    }
  }

  static dynamic pickDocument(BuildContext context,
      {List<String> allowedExtensions = const []}) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: allowedExtensions.isEmpty
            ? ['doc', 'docx', 'pdf', 'xls', 'xlsx', 'csv']
            : allowedExtensions);

    if (result != null) {
      PlatformFile file = result.files.first;

      if (!file.extension!.contains(
              RegExp(r'doc|docx|pdf|xls|xlsx|csv|DOC|DOCX|PDF|XLS|XLSX|CSV')) &&
          allowedExtensions.isEmpty) {
        Get.defaultDialog(
          contentPadding: EdgeInsets.all(20.0.h),
          titlePadding: EdgeInsets.all(20.0.h),
          barrierDismissible: true,
          content: Container(
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                    child: Text(
                  "File yang diupload harus berupa dokumen",
                  textAlign: TextAlign.center,
                ))
              ],
            ),
          ),
          title: "Kesalahan!",
        );

        return null;
      }

      if (file.size > 5000000) {
        Get.defaultDialog(
          contentPadding: EdgeInsets.all(20.0.h),
          titlePadding: EdgeInsets.all(20.0.h),
          barrierDismissible: true,
          content: Container(
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                    child: Text(
                  "File yang diupload maksimal adalah 5Mb",
                  textAlign: TextAlign.center,
                ))
              ],
            ),
          ),
          title: "Terjadi Kesalahan!",
        );

        Future.delayed(const Duration(seconds: 2), () {
          if (Get.isDialogOpen!) {
            Navigator.pop(context);
          }
        });

        return null;
      }

      return File(result.files.first.path!);
    } else {
      return null;
    }
  }

  static dynamic pickDocumentAndImage(BuildContext context) async {
    FilePickerResult? result = await FilePicker.platform
        .pickFiles(type: FileType.custom, allowedExtensions: [
      'doc',
      'docx',
      'pdf',
      'xls',
      'xlsx',
      'csv',
      'jpg',
      'png',
      'jpeg',
      'JPG',
      'PNG',
      'JPEG'
    ]);

    if (result != null) {
      PlatformFile file = result.files.first;

      if (!file.extension!.contains(RegExp(
          r'doc|docx|pdf|xls|xlsx|csv|DOC|DOCX|PDF|XLS|XLSX|CSV|jpg|png|jpeg|JPG|PNG|JPEG'))) {
        Get.defaultDialog(
          contentPadding: EdgeInsets.all(20.0.h),
          titlePadding: EdgeInsets.all(20.0.h),
          barrierDismissible: true,
          content: Container(
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                    child: Text(
                  "File yang diupload harus berupa dokumen",
                  textAlign: TextAlign.center,
                ))
              ],
            ),
          ),
          title: "Kesalahan!",
        );

        return null;
      }

      if (file.size > 5000000) {
        Get.defaultDialog(
          contentPadding: EdgeInsets.all(20.0.h),
          titlePadding: EdgeInsets.all(20.0.h),
          barrierDismissible: true,
          content: Container(
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                    child: Text(
                  "File yang diupload maksimal adalah 5Mb",
                  textAlign: TextAlign.center,
                ))
              ],
            ),
          ),
          title: "Terjadi Kesalahan!",
        );

        Future.delayed(const Duration(seconds: 2), () {
          if (Get.isDialogOpen!) {
            Navigator.pop(context);
          }
        });

        return null;
      }

      return File(result.files.first.path!);
    } else {
      return null;
    }
  }

  static String getCountInHumans(int length) {
    var humansReadble = "";
    if (length >= 1000 && length < 1000000) {
      humansReadble = "Rb";
    }

    if (length >= 1000000 && length < 1000000000) {
      humansReadble = "M";
    }

    return length.toString() + humansReadble;
  }

  static String sayHello() {
    var time = DateFormat('HH').format(DateTime.now());

    if (int.parse(time) >= 0 && int.parse(time) < 10) {
      return "Good Morning";
    }

    if (int.parse(time) >= 10 && int.parse(time) < 18) {
      return "Good Afternoon";
    }

    if (int.parse(time) >= 18 && int.parse(time) <= 24) {
      return "Good Night";
    }

    return "";
  }

  static FadeInImage fadeInImage(String image) {
    return FadeInImage.assetNetwork(
        fit: BoxFit.cover,
        placeholder: kTransparentImage.toString(),
        image: image,
        imageErrorBuilder:
            (BuildContext context, Object object, StackTrace? stackTrace) {
          return Image.asset("assets/images/no_image_available.png");
        });
  }

  static String averageRate(String avg) {
    return double.parse(avg).toStringAsFixed(1);
  }

  static void futureDialogLoadingBool(
      dynamic future, String successMessage, Widget? goToPage) {
    Get.defaultDialog(
      contentPadding: EdgeInsets.all(20.0.h),
      titlePadding: EdgeInsets.all(20.0.h),
      barrierDismissible: false,
      content: Container(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            FutureBuilder(
                future: future.timeout(const Duration(seconds: 15),
                    onTimeout: () => "timeout"),
                builder: (context, AsyncSnapshot<Object> snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const CircularProgressIndicator();
                  } else {
                    // login gagal
                    if (snapshot.data is String) {
                      Future.delayed(const Duration(seconds: 2))
                          .then((dynamic object) {
                        Navigator.pop(context);
                      });

                      return Expanded(
                          child: Text(
                        snapshot.data as String,
                        textAlign: TextAlign.center,
                      ));

                      // login berhasil
                    } else if (snapshot.data == true) {
                      Future.delayed(const Duration(seconds: 2))
                          .then((dynamic object) {
                        if (goToPage != null) {
                          Get.offAll(() => goToPage,
                              transition: Transition.rightToLeft);
                        }
                      });

                      Navigator.pop(context);

                      return Text(successMessage);
                      // server timeout
                    } else {
                      Future.delayed(const Duration(seconds: 2))
                          .then((dynamic object) {
                        Navigator.pop(context);
                      });

                      return const Expanded(
                          child: Text(
                        "Timeout",
                        textAlign: TextAlign.center,
                      ));
                    }
                  }
                })
          ],
        ),
      ),
      title: "Tunggu sebentar",
    );
  }

  static Widget loadMoreWidget(Function() onTap) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: onTap,
          child: const Icon(
            Icons.refresh,
          ),
        ),
        SizedBox(
          width: Sizing.w8px,
        ),
        const Text(
          "Load More...",
        )
      ],
    );
  }

  static double? tryParseToDouble(dynamic value) {
    if (value == null) return null;

    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value.trim());

    return null;
  }

  // 2. compress file and get file.
  static Future<File> testCompressAndGetFile(File file) async {
    var result = await FlutterImageCompress.compressWithFile(
      file.absolute.path,
      quality: 75,
    );

    final tempDir = await getTemporaryDirectory();
    File newFile = await File('${tempDir.path}/file1.png').create();

    newFile.writeAsBytesSync(result!);

    return newFile;
  }

  static Future<Uint8List> testCompressAndGetUint8List(Uint8List uint8list,
      {int quality = 50}) async {
    var result = await FlutterImageCompress.compressWithList(uint8list,
        quality: quality);

    return result;
  }

  static void openImageInBrowser(String url) async {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  static void openFileWithDefaultApplication(String path) async {
    // kalau sekali g mau dia, aneh emang
    for (var i = 0; i < 2; i++) {
      if (File(path).existsSync()) {
        OpenFileSafePlus.open(path).then((openResult) {
          if (openResult.type != ResultType.done) {
            util.showToast("no_default_application".tr);
          }
        });
      } else {
        showToast("cannot_open_file".tr);
      }
    }
  }

  static void openLinkInBrowser(String url) async {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  static void openWhatsapp(String number, {String? text}) async {
    await launchUrl(Uri.parse("https://wa.me/$number?text=${text ?? ""}"),
        mode: LaunchMode.externalApplication);
  }

  static void openLinkInGmap(String query) async {
    await launchUrl(
        Uri.parse("https://www.google.com/maps/search/?api=1&query=$query"),
        mode: LaunchMode.externalApplication);
  }

  static void openEmailApp(String email) async {
    await launchUrl(Uri.parse("mailto:$email"),
        mode: LaunchMode.externalApplication);
  }

  static void showAbout(context) async {
    showAboutDialog(
        context: context,
        useRootNavigator: false,
        applicationName: ConfigEnvironments.appName,
        applicationIcon: Container(
          width: Sizing.w64px,
          height: Sizing.h64px,
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage("assets/launcher icon.png"),
                  fit: BoxFit.contain)),
        ),
        applicationVersion: ConfigEnvironments.appVersion,
        children: [
          const Text(ConfigEnvironments.appDeskripsi),
        ]);
  }

  static void openDocumentInGoogleDocs(String url) async {
    if (await canLaunchUrl(
        Uri.parse("https://docs.google.com/viewer?url=$url"))) {
      await launchUrl(Uri.parse("https://docs.google.com/viewer?url=$url"),
          mode: LaunchMode.externalApplication);
    } else {
      showToast("Could not launch $url");
    }
  }

  static void ajaxDialog(Future<Object> future,
      Widget Function(AsyncSnapshot<Object> snapshot) onSuccess) {
    Get.defaultDialog(
      contentPadding: EdgeInsets.all(20.0.h),
      titlePadding: EdgeInsets.all(20.0.h),
      barrierDismissible: false,
      content: Container(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            FutureBuilder(
                future: future,
                builder: (context, AsyncSnapshot<Object> snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const CircularProgressIndicator();
                  } else {
                    // login gagal
                    if (snapshot.data is String) {
                      return Expanded(
                          child: Text(
                        snapshot.data.toString(),
                        textAlign: TextAlign.center,
                      ));

                      // login berhasil
                    }

                    if (snapshot.hasError) {
                      return Expanded(
                          child: Text(
                        "Timeout / ${snapshot.error}",
                        textAlign: TextAlign.center,
                      ));
                    }

                    Future.delayed(const Duration(seconds: 1), () {
                      Get.close(0);
                    });

                    return onSuccess(snapshot);
                  }
                })
          ],
        ),
      ),
      title: "Tunggu sebentar",
    );
  }

  static String limitString(String string, int i, String elipsisString) {
    if (string.length <= i) {
      return string.substring(0, string.length);
    } else {
      return string.substring(0, i) + elipsisString;
    }
  }

  static Future<File> downloadFile(String url) async {
    final dio = Dio();

    String fileName = Uri.decodeFull(
        "${(await getExternalStorageDirectory())!.path}/${DateTime.now().millisecond}/${basename(url)}");

    await dio.download(url, fileName);
    var newFile = File(fileName);

    return newFile;
  }

  static String getFileSize(String filepath, int decimals) {
    var file = File(filepath);
    int bytes = file.lengthSync();
    if (bytes <= 0) return "0 B";
    var suffixes = ["B", "KB", "MB", "GB", "TB", "PB", "EB", "ZB", "YB"];
    var i = (dartMath.log(bytes) / dartMath.log(1024)).floor();
    return '${(bytes / dartMath.pow(1024, i)).toStringAsFixed(decimals)} ${suffixes[i]}';
  }

  static String? parseHtmlString(String htmlString) {
    return Bidi.stripHtmlIfNeeded(htmlString);
  }

  static bool verifyJwtToken(String token) {
    try {
      // Verify a token (SecretKey for HMAC & PublicKey for all the others)
      final jwt = JWT.verify(
          token, SecretKey(ConfigEnvironments.getEnvironments()['secretKey']!));

      return true;
    } on JWTExpiredException {
      return false;
    } on JWTException {
      return false; // ex: invalid signature
    }
  }

  static Future<Position?> determinePosition(BuildContext context) async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      util.showDialogOk(context, "error".tr, "location_service_not_enabled".tr);

      return null;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        util.showDialogOk(
            context, "Kesalahan", 'Location permissions are denied');

        return null;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      util.showDialogOk(context, "Kesalahan",
          'Location permissions are permanently denied, we cannot request permissions.');

      return null;
    }

    return await Geolocator.getCurrentPosition();
  }

  static Future<File?> pickImageFromCamera() async {
    final ImagePicker picker = ImagePicker();

    final XFile? image = await picker.pickImage(source: ImageSource.camera);

    if (image != null) {
      return File(image.path);
    }

    return null;
  }

  static List<T> removeDuplicatesByKey<T, K>(
    List<T> list,
    K Function(T item) keySelector,
  ) {
    final seenKeys = <K>{};
    return list.where((item) => seenKeys.add(keySelector(item))).toList();
  }

  static List<T> removeDuplicatesByKeys<T>(
    List<T> list,
    Object Function(T item) keySelector,
  ) {
    final seen = <Object>{};
    return list.where((item) => seen.add(keySelector(item))).toList();
  }

  static Widget displayImage(
    String source, {
    BoxFit fit = BoxFit.cover,
    double? width,
    double? height,
    bool isCircular = false,
    double borderRadius = 8.0,
  }) {
    final isBase64 = source.startsWith('data:image') ||
        (!source.startsWith('http') && !source.startsWith('https'));

    Widget imageWidget;

    try {
      if (isBase64) {
        final base64Str =
            source.contains(',') ? source.split(',').last : source;
        Uint8List bytes = base64Decode(base64Str);
        imageWidget = Image.memory(
          bytes,
          fit: fit,
          width: width,
          height: height,
          errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
        );
      } else {
        imageWidget = Image.network(
          source,
          fit: fit,
          width: width,
          height: height,
          errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
        );
      }
    } catch (_) {
      return const Icon(Icons.error_outline);
    }

    if (isCircular) {
      return ClipOval(child: imageWidget);
    } else if (borderRadius > 0) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: imageWidget,
      );
    }

    return imageWidget;
  }
}

extension Iterables<E> on Iterable<E> {
  Map<K, List<E>> groupBy<K>(K Function(E) keyFunction) => fold(
      <K, List<E>>{},
      (Map<K, List<E>> map, E element) =>
          map..putIfAbsent(keyFunction(element), () => <E>[]).add(element));
}

//Example of capitalize first letter of String using extension method
extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1)}";
  }
}
