import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:geoabsensi/app/data/remote/models/user/providers/user_provider.dart';
import 'package:geoabsensi/app/data/remote/models/user/user_model.dart';
import 'package:geoabsensi/core/helpers/util.dart';
import 'package:geoabsensi/infrastructure/services/user_service.dart';
import 'package:get/get.dart';

class AccountController extends GetxController {
  void logout() {
    util.showDialogOkCancel(Get.context!, "are_u_sure".tr, "${"logout".tr}?",
        () {
      UserProvider().logout().then((value) {
        value.fold((ifLeft) {
          util.showToast(ifLeft.data!.getErrorsString());
        }, (ifRight) {
          UserService.logoutAndRemoveStorage();
        });
      });
    });
  }

  void updatePhotoProfile() async {
    var file = await util.pickImage(Get.context!);

    if (file != null) {
      UserProvider()
          .updatePhotoProfile(User.fromJson({}), file: file)
          .then((either) {
        either.fold((ifLeft) {}, (ifRight) {
          UserService.setUserLogin(ifRight.data!);
        });
      });
    }
  }
}
