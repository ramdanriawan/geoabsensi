import 'dart:async';

import 'package:geoabsensi/app/data/local/models/user/user_token_model.dart';
import 'package:geoabsensi/app/data/remote/models/user/user_model.dart';
import 'package:geoabsensi/infrastructure/dal/services/AttendanceService.dart';
import 'package:geoabsensi/infrastructure/dal/services/BreakTimeService.dart';
import 'package:geoabsensi/infrastructure/dal/services/BreakTypeService.dart';
import 'package:geoabsensi/infrastructure/dal/services/OffDayService.dart';
import 'package:geoabsensi/infrastructure/dal/services/OffTypeService.dart';
import 'package:geoabsensi/infrastructure/dal/services/OverTimeService.dart';
import 'package:geoabsensi/infrastructure/dal/services/OverTypeService.dart';
import 'package:geoabsensi/infrastructure/dal/services/PaySlipService.dart';
import 'package:geoabsensi/infrastructure/dal/services/RecapeService.dart';
import 'package:geoabsensi/infrastructure/dal/services/TripService.dart';
import 'package:geoabsensi/infrastructure/dal/services/TripTypeService.dart';
import 'package:geoabsensi/infrastructure/dal/services/VisitService.dart';
import 'package:geoabsensi/infrastructure/dal/services/VisitTypeService.dart';
import 'package:geoabsensi/infrastructure/services/application_service.dart';
import 'package:geoabsensi/infrastructure/services/geolocator_service.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:geoabsensi/app/data/remote/models/user/providers/user_provider.dart';
import 'package:geoabsensi/core/helpers/util.dart';
import 'package:geoabsensi/infrastructure/services/firebase_service.dart';
import 'package:geoabsensi/infrastructure/services/locale_service.dart';
import 'package:geoabsensi/infrastructure/services/notification_service.dart';
import 'package:geoabsensi/infrastructure/services/permission_service.dart';
import 'package:geoabsensi/infrastructure/services/theme_service.dart';

class UserService extends GetxService {
  static final String _userLoginKey = "user";
  static final String collectionId = "users";
  static final GetStorage _getStorage = GetStorage();
  static final Rx<User?> _userLogin = Rx<User?>(null);

  static Rx<User?> get userLogin => _userLogin;

  static setUserLogin(User? value) {
    _userLogin.value = value;

    _userLogin.refresh();
  }

  static Future<void> writeUserToken(UserTokenModel userLogin) async {
    await _getStorage.write(_userLoginKey, userLogin.toJson());
  }

  static UserTokenModel? getUserToken() {
    var userLogin = _getStorage.read<Map<String, dynamic>>(_userLoginKey);

    if (userLogin != null) {
      var userModelLocal = UserTokenModel.fromJson(userLogin);

      return userModelLocal;
    }

    return null;
  }

  static void listenUser({Function(User? user)? callback}) async {
    Timer.periodic(Duration(milliseconds: 100), (timer) {
      if (UserService.getUserToken() == null) {
        return;
      }

      UserProvider().me().then((either) {
        either.fold((ifLeft) {}, (ifRight) {
          User user = ifRight.data!;
          setUserLogin(user);
        });
      });

      timer.cancel();
    });
  }

  static void logoutAndRemoveStorage() async {
    await _getStorage.remove(_userLoginKey);

    Get.reset(clearRouteBindings: true);

    UserService.initialDefaultServiceForApp();
    LocaleService().restartAppUsingNewLocale();
  }

  static void initialDefaultServiceForApp() {
    Get.put(ThemeService());
    Get.put(LocaleService());
    Get.put(PermissionService());
  }

  static void initialServiceForUserLoggedIn() {
    if (UserService.getUserToken() == null) {
      return;
    }

    Get.put(NotificationService());
    Get.put(FirebaseService());
    Get.put(UserService());
    Get.put(ApplicationService());
    Get.put(GeolocatorService());
    Get.put(AttendanceService());
    Get.put(BreakTimeService());
    Get.put(OverTimeService());
    Get.put(OffDayService());
    Get.put(TripService());
    Get.put(VisitService());
    Get.put(PaySlipService());
    Get.put(RecapeService());
    Get.put(BreakTypeService());
    Get.put(OffTypeService());
    Get.put(OverTypeService());
    Get.put(TripTypeService());
    Get.put(VisitTypeService());

    Future.delayed(Duration(milliseconds: 1000), () async {
      UserService.listenUser(callback: (newUserUpdate) async {
        if (!newUserUpdate!.isUserCanLogin!) {
          await util.showDialogOk(Get.context!, newUserUpdate.status!,
              newUserUpdate.userCanLoginReason!);

          logoutAndRemoveStorage();
        }
      });
    });

    // cek permission, kalau belum request
    Future.delayed(Duration(milliseconds: 1000), () {
      PermissionService()
          .getNotificationPermission()
          .then((permissionStatus) {});
    });
  }
}
