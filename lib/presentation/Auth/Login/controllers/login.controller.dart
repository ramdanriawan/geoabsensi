import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:geoabsensi/app/data/local/models/user/user_token_model.dart';
import 'package:geoabsensi/app/data/remote/models/user/providers/user_provider.dart';
import 'package:geoabsensi/core/helpers/util.dart';
import 'package:geoabsensi/core/widgets/CustomLoadingOverFlayDialog.dart';
import 'package:geoabsensi/infrastructure/navigation/routes.dart';
import 'package:geoabsensi/infrastructure/services/user_service.dart';

class LoginController extends GetxController {
  var emailTEC = TextEditingController();
  var passwordTEC = TextEditingController();

  void login() {
    if (emailTEC.text.isEmpty || passwordTEC.text.isEmpty) {
      util.showToast("all_field_must_be_filled".tr);

      return;
    }

    showLoadingOverFlayDialog();
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    UserService.initialDefaultServiceForApp();
  }

  void showLoadingOverFlayDialog() async {
    var deviceInfoData = (await DeviceInfoPlugin().deviceInfo);

    debugPrint(deviceInfoData.toString());

    Get.dialog(CustomLoadingOverFlaydialog<UserTokenModel>(
      future: UserProvider().login(
          email: emailTEC.text,
          password: passwordTEC.text,
          display: (await DeviceInfoPlugin().deviceInfo).data['display']),
      onSuccess: (dynamic data) async {
        UserTokenModel userTokenModel = data as UserTokenModel;

        await UserService.writeUserToken(userTokenModel);


        Future.delayed(Duration(milliseconds: 250), () {
          UserService.initialServiceForUserLoggedIn();

          Get.offAllNamed(Routes.MENU_VIEW);
        });
      },
    ));
  }

  void createAndLoginGeneralForMobile() {
    Get.dialog(CustomLoadingOverFlaydialog<UserTokenModel>(
      future: UserProvider().createAndLoginGeneralForMobile(),
      onSuccess: (dynamic data) async {
        UserTokenModel userTokenModel = data as UserTokenModel;

        await UserService.writeUserToken(userTokenModel);

        Future.delayed(Duration(milliseconds: 250), () {
          UserService.initialServiceForUserLoggedIn();

          Get.offAllNamed(Routes.MENU_VIEW);
        });
      },
    ));
  }
}
