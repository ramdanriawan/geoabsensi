import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:external_path/external_path.dart';
import 'package:flutter/material.dart';
import 'package:geoabsensi/app/data/local/models/user/favorite_model.dart';
import 'package:geoabsensi/core/helpers/path_helper.dart';
import 'package:geoabsensi/core/helpers/util.dart';
import 'package:geoabsensi/infrastructure/theme/sizing.dart';
import 'package:geoabsensi/infrastructure/services/convert_service.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:path/path.dart';
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';

class ViewFilesService extends GetxService {
  var convertService = Get.find<ConvertService>();

  RxList<File> pdfConvertedList = RxList<File>([]);
  RxList<File> pdfLocalList = RxList<File>([]);
  RxList<File> pdfFavoriteList = RxList<File>([]);

  var favoriteFilesKey = 'favorite_files_key';

  List<String> get allowedExtensions {
    return ['.pdf'];
  }

  ViewFilesService() {
    setPdfConvertedList(); // gak mau lewat initialisasi controller, maunya lewat screen n middleware
  }

  RxList<File> getPdfConvertedList() {
    return pdfConvertedList;
  }

  RxList<File> getPdfLocalList() {
    return pdfLocalList;
  }

  RxList<File> getPdfFavoriteList() {
    return pdfFavoriteList;
  }

  Future setPdfLocalList() async {
    for (var directory in [
      ExternalPath.DIRECTORY_MUSIC,
      ExternalPath.DIRECTORY_PODCASTS,
      ExternalPath.DIRECTORY_RINGTONES,
      ExternalPath.DIRECTORY_ALARMS,
      ExternalPath.DIRECTORY_NOTIFICATIONS,
      ExternalPath.DIRECTORY_PICTURES,
      ExternalPath.DIRECTORY_MOVIES,
      ExternalPath.DIRECTORY_DOWNLOAD,
      ExternalPath.DIRECTORY_SCREENSHOTS,
      ExternalPath.DIRECTORY_AUDIOBOOKS,
      ExternalPath.DIRECTORY_DCIM
    ]) {
      var directoryPath = (await PathHelper.getPublicDirectory(directory))!;

      // kalau g ada jangan di listen
      if (!Directory(directoryPath).existsSync()) {
        return;
      }

      Directory(directoryPath)
          .list(recursive: false, followLinks: false)
          .listen((FileSystemEntity entity) {
        // kita cek dulu filenya ada atau tidak dan kita cek dulu apakah extensi yg di bolehkan atau tidak
        addToPdfLocalList(entity);
      });
    }
  }

  void addToPdfLocalList(FileSystemEntity entity) {
    if (File(entity.path).existsSync() &&
        allowedExtensions.firstWhereOrNull(
                (element) => extension(entity.path).toLowerCase() == element) !=
            null) {
      var pdfFileCheck = pdfLocalList
          .firstWhereOrNull((element) => element.path == entity.path);

      if (pdfFileCheck == null) {
        pdfLocalList.add(File(entity.path));
      }

      pdfLocalList.sort((x, y) {
        if (x.existsSync() && y.existsSync()) {
          return y.lastModifiedSync().compareTo(x.lastModifiedSync());
        }

        return 0;
      });

      pdfLocalList.refresh();
    }
  }

  Future<void> setPdfConvertedList() async {
    Directory((await PathHelper.getDocumentsDirectory())!)
        .list(recursive: true, followLinks: true)
        .listen((FileSystemEntity entity) {
      // kita cek dulu filenya ada atau tidak dan kita cek dulu apakah extensi yg di bolehkan atau tidak
      addToPdfConvertedList(entity);
    });
  }

  Future<bool> addToFavorite(String filePath) async {
    GetStorage getStorage = GetStorage();

    if (File(filePath).existsSync()) {
      if (getStorage.read(favoriteFilesKey) == null) {
        await getStorage.write(favoriteFilesKey, jsonEncode([]));
      }

      var pdfFavoriteListFromStorage =
          (jsonDecode(await getStorage.read(favoriteFilesKey)) as List)
              .map((e) => FavoriteModel.fromJson(e))
              .toList();

      pdfFavoriteListFromStorage.add(FavoriteModel(
          id: DateTime.now().millisecondsSinceEpoch,
          path: filePath,
          createdAt: DateTime.now().toString()));

      await getStorage.write(
          favoriteFilesKey, jsonEncode(pdfFavoriteListFromStorage));

      return true;
    }

    return false;
  }

  Future<bool> removeFromFavorite(String filePath) async {
    GetStorage getStorage = GetStorage();

    if (File(filePath).existsSync()) {
      if (getStorage.read(favoriteFilesKey) == null) {
        await getStorage.write(favoriteFilesKey, jsonEncode([]));
      }

      if (await checkIsInFavorite(filePath)) {
        pdfFavoriteList.removeWhere((element) => element.path == filePath);

        var pdfFavoriteListFromStorage =
            (jsonDecode(await getStorage.read(favoriteFilesKey)) as List)
                .map((e) => FavoriteModel.fromJson(e))
                .toList();

        pdfFavoriteListFromStorage
            .removeWhere((element) => element.path == filePath);

        await getStorage.write(
            favoriteFilesKey, jsonEncode(pdfFavoriteListFromStorage));

        return true;
      }
    }

    return false;
  }

  Future<bool> checkIsInFavorite(String filePath) async {
    return pdfFavoriteList
            .firstWhereOrNull((element) => element.path == filePath) !=
        null;
  }

  Future<void> setPdfFavoriteList() async {
    GetStorage getStorage = GetStorage();

    if (getStorage.read(favoriteFilesKey) == null) {
      await getStorage.write(favoriteFilesKey, jsonEncode([]));
    }

    var pdfFavoriteListFromStorage =
        (jsonDecode(await getStorage.read(favoriteFilesKey)) as List)
            .map((e) => FavoriteModel.fromJson(e))
            .toList();

    for (var favoriteModel in pdfFavoriteListFromStorage) {
      var filePath = favoriteModel.path;

      if (filePath != null) {
        var entity = File(filePath);

        addToPdfFavoriteList(entity);
      }
    }
  }

  void addToPdfFavoriteList(FileSystemEntity entity) {
    if (File(entity.path).existsSync() &&
        allowedExtensions.firstWhereOrNull(
                (element) => extension(entity.path).toLowerCase() == element) !=
            null) {
      var pdfFileCheck = pdfFavoriteList
          .firstWhereOrNull((element) => element.path == entity.path);

      if (pdfFileCheck == null) {
        pdfFavoriteList.add(File(entity.path));
      }

      pdfFavoriteList.sort((x, y) {
        if (x.existsSync() && y.existsSync()) {
          return y.lastModifiedSync().compareTo(x.lastModifiedSync());
        }

        return 0;
      });

      pdfFavoriteList.refresh();
    }
  }

  void addToPdfConvertedList(FileSystemEntity entity) {
    if (File(entity.path).existsSync() &&
        allowedExtensions.firstWhereOrNull(
                (element) => extension(entity.path).toLowerCase() == element) !=
            null) {
      var pdfFileCheck = pdfConvertedList
          .firstWhereOrNull((element) => element.path == entity.path);

      if (pdfFileCheck == null) {
        pdfConvertedList.add(File(entity.path));
      }

      pdfConvertedList.sort((x, y) {
        if (x.existsSync() && y.existsSync()) {
          return y.lastModifiedSync().compareTo(x.lastModifiedSync());
        }

        return 0;
      });

      pdfConvertedList.refresh();
    }
  }

  Future<void> print(File pdfFile) async {
    await Printing.layoutPdf(
        name: basename(pdfFile.path),
        usePrinterSettings: true,
        onLayout: (PdfPageFormat format) async {
          return pdfFile.readAsBytesSync();
        });
  }

  Future<void> deletePdf(File pdfFile,
      {Function()? noFileAgainCallback}) async {
    await File(pdfFile.path).delete().then((value) {
      pdfConvertedList.removeWhere((element) => element.path == pdfFile.path);
      pdfConvertedList.refresh();

      return null;
    });

    if (getPdfConvertedList().isEmpty) {
      if (noFileAgainCallback != null) {
        noFileAgainCallback();
      }
    }
  }

  Future<void> removePdfFileAll({Function()? noFileAgainCallback}) async {
    pdfConvertedList.removeWhere((element) {
      var file = File(element.path);
      if (file.existsSync()) {
        try {
          file.delete();
        } catch (error) {}
      }

      return true;
    });

    pdfConvertedList.refresh();

    if (noFileAgainCallback != null) {
      noFileAgainCallback();
    }
  }

  void openPdf(File pdfFile, {Function()? fileNotExistsCallback}) {
    if (File(pdfFile.path).existsSync()) {
      util.openFileWithDefaultApplication(pdfFile.path);
    } else {
      if (fileNotExistsCallback != null) {
        fileNotExistsCallback();
      }
    }
  }

  void convertToDocx(File pdfFile) {
    util.showDialogOkCancel(
        Get.context!, "confirmation".tr, "convert_to_docx".tr, () {
      Get.close(1);
      Get.showSnackbar(GetSnackBar(
        title: "converting".tr,
        padding: EdgeInsets.only(
            left: Sizing.w20px,
            top: Sizing.h10px,
            right: Sizing.w30px,
            bottom: Sizing.h10px),
        backgroundColor: Theme.of(Get.context!).colorScheme.primary,
        onTap: (snackbar) {},
        message: "take_few_minutes".tr,
        isDismissible: true,
        mainButton: GestureDetector(
            onTap: () {
              Get.closeCurrentSnackbar();
            },
            child: Container(
              padding: const EdgeInsets.all(5),
              decoration:
                  BoxDecoration(shape: BoxShape.circle, color: AppColors.white),
              child: Icon(
                FontAwesomeIcons.xmark,
                color: AppColors.red,
                size: Sizing.i20px,
              ),
            )),
        icon: FutureBuilder<File?>(
            future: convertService.convertToDocx(pdfFile),
            builder: (x, snapshost) {
              if (snapshost.connectionState != ConnectionState.done) {
                return LinearProgressIndicator(
                  color: AppColors.primaryTheme.shade200,
                );
              }

              Future.delayed(const Duration(seconds: 1), () {
                Get.closeCurrentSnackbar();
              });

              if (snapshost.hasError || snapshost.data == null) {
                return Icon(
                  FontAwesomeIcons.exclamation,
                  color: Theme.of(Get.context!).colorScheme.error,
                  size: Sizing.i26px,
                );
              }

              Future.delayed(const Duration(seconds: 1), () {
                util.openFileWithDefaultApplication(
                    (snapshost.data as File).path);
              });

              return Icon(
                FontAwesomeIcons.check,
                color: Theme.of(Get.context!).colorScheme.tertiary,
                size: Sizing.i26px,
              );
            }),
      ));
    });
  }
}
