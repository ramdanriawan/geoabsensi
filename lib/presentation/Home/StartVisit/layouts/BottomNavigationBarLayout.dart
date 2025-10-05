import 'package:get/get.dart';
import 'package:geoabsensi/presentation/Home/controllers/home.controller.dart';

class BottomNavigationBarLayout {
  var homeController = Get.find<HomeController>();

  // Widget? getBottomNavigationBar() {
  //   // return null;
  //
  //   return Obx(
  //     () => BottomNavigationBar(
  //         currentIndex: menuViewController.screenIndex.value,
  //         onTap: (index) {
  //           menuViewController.screenIndex.value;
  //           menuViewController.changeScreenIndex(index);
  //         },
  //         items: [
  //           BottomNavigationBarItem(
  //               label: "home".tr, icon: const Icon(FontAwesomeIcons.building,)),
  //           BottomNavigationBarItem(
  //               label: "ticket".tr, icon: const Icon(FontAwesomeIcons.message)),
  //           BottomNavigationBarItem(
  //               label: "favorite".tr, icon: Icon(FontAwesomeIcons.heart)),
  //           BottomNavigationBarItem(
  //               label: "user".tr, icon: const Icon(FontAwesomeIcons.user)),
  //         ]),
  //   );
  // }
}
