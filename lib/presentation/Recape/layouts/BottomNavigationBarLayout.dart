import 'package:flutter/material.dart';

class BottomNavigationBarLayout {
  Widget? getBottomNavigationBar() {
    // return null;

    return BottomNavigationBar(
      currentIndex: 1,
        onTap: (index) {

        }, items: [
      // BottomNavigationBarItem(
      //     label: "recape".tr,
      //     icon: const Icon(FontAwesomeIcons.recape)
      // ),
      // BottomNavigationBarItem(
      //     label: "user".tr,
      //     icon: const Icon(FontAwesomeIcons.user)
      // ),
    ]);
  }
}
