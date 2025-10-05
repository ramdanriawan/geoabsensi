import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:geoabsensi/infrastructure/navigation/bindings/controllers/start_off_day.controller.binding.dart';
import 'package:geoabsensi/infrastructure/navigation/middlewares/AuthMiddleware.dart';
import 'package:geoabsensi/presentation/Home/StartOffDay/start_off_day.screen.dart';

import '../../config.dart';
import '../../presentation/screens.dart';
import 'bindings/controllers/controllers_bindings.dart';
import 'routes.dart';

class EnvironmentsBadge extends StatelessWidget {
  final Widget child;

  const EnvironmentsBadge({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    var env = ConfigEnvironments.getEnvironments()['env'];
    return env != Environments.PRODUCTION
        ? Banner(
            location: BannerLocation.topStart,
            message: env!,
            child: child,
          )
        : SizedBox(child: child);
  }
}

class Nav {
  static List<GetPage> routes = [
    GetPage(
      name: Routes.HOME,
      page: () => const HomeScreen(),
      binding: HomeControllerBinding(),
    ),
    GetPage(
      name: Routes.SPLASH,
      page: () => const SplashScreen(),
      binding: SplashControllerBinding(),
    ),
    GetPage(
      name: Routes.HISTORY,
      page: () => const HistoryScreen(),
      binding: HistoryControllerBinding(),
    ),
    GetPage(
      name: Routes.SETTING,
      page: () => const SettingScreen(),
      binding: SettingControllerBinding(),
    ),
    GetPage(
        name: Routes.MENU_VIEW,
        page: () => MenuViewScreen(),
        binding: MenuViewControllerBinding(),
        middlewares: [AuthMiddleware()]),
    GetPage(
      name: Routes.PAY_SLIP,
      page: () => const PaySlipScreen(),
      binding: PaySlipControllerBinding(),
    ),
    GetPage(
      name: Routes.RECAPE,
      page: () => const RecapeScreen(),
      binding: RecapeControllerBinding(),
    ),
    GetPage(
      name: Routes.ACCOUNT,
      page: () => AccountScreen(),
      binding: AccountControllerBinding(),
    ),
    GetPage(
      name: Routes.LOGIN,
      page: () => LoginScreen(),
      binding: LoginControllerBinding(),
    ),
    GetPage(
      name: Routes.MOTIVATIONAL,
      page: () => MotivationalScreen(),
      binding: MotivationalControllerBinding(),
    ),
    GetPage(
      name: Routes.USER_SHIFT,
      page: () => const UserShiftScreen(),
      binding: UserShiftControllerBinding(),
    ),
    GetPage(
      name: Routes.APPLICATION,
      page: () => const ApplicationScreen(),
      binding: ApplicationControllerBinding(),
    ),
    GetPage(
      name: Routes.CURRENT_DATE,
      page: () => CurrentDateScreen(),
      binding: CurrentDateControllerBinding(),
    ),
    GetPage(
      name: Routes.START_ATTENDANCE,
      page: () => StartAttendanceScreen(),
      binding: StartAttendanceControllerBinding(),
    ),
    GetPage(
      name: Routes.END_ATTENDANCE,
      page: () => EndAttendanceScreen(),
      binding: EndAttendanceControllerBinding(),
    ),
    GetPage(
      name: Routes.START_BREAK_TIME,
      page: () => StartBreakTimeScreen(),
      binding: StartBreakTimeControllerBinding(),
    ),
    GetPage(
      name: Routes.END_BREAK_TIME,
      page: () => EndBreakTimeScreen(),
      binding: EndBreakTimeControllerBinding(),
    ),
    GetPage(
      name: Routes.BREAK_TIME,
      page: () => BreakTimeScreen(),
      binding: BreakTimeControllerBinding(),
    ),
    GetPage(
      name: Routes.OVER_TIME,
      page: () => OverTimeScreen(),
      binding: OverTimeControllerBinding(),
    ),
    GetPage(
      name: Routes.START_OVER_TIME,
      page: () => StartOverTimeScreen(),
      binding: StartOverTimeControllerBinding(),
    ),
    GetPage(
      name: Routes.END_OVER_TIME,
      page: () => EndOverTimeScreen(),
      binding: EndOverTimeControllerBinding(),
    ),
    GetPage(
      name: Routes.OFF_DAY,
      page: () => OffDayScreen(),
      binding: OffDayControllerBinding(),
    ),
    GetPage(
      name: Routes.START_OFF_DAY,
      page: () => StartOffDayScreen(),
      binding: StartOffDayControllerBinding(),
    ),
    GetPage(
      name: Routes.TRIP,
      page: () => TripScreen(),
      binding: TripControllerBinding(),
    ),
    GetPage(
      name: Routes.START_TRIP,
      page: () => StartTripScreen(),
      binding: StartTripControllerBinding(),
    ),
    GetPage(
      name: Routes.END_TRIP,
      page: () => EndTripScreen(),
      binding: EndTripControllerBinding(),
    ),
    GetPage(
      name: Routes.START_ATTENDANCE_TRIP,
      page: () => StartAttendanceTripScreen(),
      binding: StartAttendanceTripControllerBinding(),
    ),
    GetPage(
      name: Routes.VISIT,
      page: () => VisitScreen(),
      binding: VisitControllerBinding(),
    ),
    GetPage(
      name: Routes.START_VISIT,
      page: () => StartVisitScreen(),
      binding: StartVisitControllerBinding(),
    ),
    GetPage(
      name: Routes.START_ATTENDANCE_VISIT,
      page: () => StartAttendanceVisitScreen(),
      binding: StartAttendanceVisitControllerBinding(),
    ),
    GetPage(
      name: Routes.PAY_SLIP_DETAIL,
      page: () => const PaySlipDetailScreen(),
      binding: PaySlipDetailControllerBinding(),
    ),
  ];
}
