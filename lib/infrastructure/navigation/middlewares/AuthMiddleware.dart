import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:geoabsensi/core/helpers/util.dart';
import 'package:geoabsensi/infrastructure/navigation/navigation.dart';
import 'package:geoabsensi/infrastructure/navigation/routes.dart';
import 'package:geoabsensi/infrastructure/services/user_service.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    // TODO: implement redirect

    return super.redirect(route);
  }

  @override
  GetPage? onPageCalled(GetPage? page) {
    var redirectRouteWhenNotAuthenticated =
        Nav.routes.firstWhere((item) => item.name == Routes.LOGIN);

    // kalau
    if (UserService.getUserToken() == null) {
      return super.onPageCalled(redirectRouteWhenNotAuthenticated);
    }

    // // kalau tokennya sudah expired
    // Future.delayed(Duration(seconds: 5), () {
    //   if (!util.verifyJwtToken(UserService.getUserToken()!.jwtToken!)) {
    //     UserService.logoutAndRemoveStorage();
    //   }
    // });
    //
    // Future.delayed(Duration(seconds: 5), () {
    //   if (UserService.userLogin.value == null) {
    //     UserService.logoutAndRemoveStorage();
    //   }
    // });

    return super.onPageCalled(page);
  }
}
