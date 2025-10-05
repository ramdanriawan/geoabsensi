
import 'package:flutter/material.dart';
import 'package:geoabsensi/core/helpers/util.dart';
import 'package:geoabsensi/infrastructure/services/view_files_service.dart';
import 'package:get/get.dart';

class ViewFileMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    // TODO: implement redirect

    return super.redirect(route);
  }

  @override
  GetPage? onPageCalled(GetPage? page) {
    var viewsFileService = Get.find<ViewFilesService>();

    Future.delayed(Duration.zero, () {
      if (viewsFileService.getPdfConvertedList().isEmpty && viewsFileService.getPdfLocalList().isEmpty) {
        Get.close(0);

        util.showToast("no_pdf_file".tr);
      }
    });

    return super.onPageCalled(page);
  }

  @override
  void onPageDispose() {
    // TODO: implement onPageDispose

    super.onPageDispose();
  }
}
