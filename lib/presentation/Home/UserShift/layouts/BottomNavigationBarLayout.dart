import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class BottomNavigationBarLayout {
  Widget? getBottomNavigationBar() {
    // return null;

    return BottomNavigationBar(
      currentIndex: 1,
        onTap: (index) {

        }, items: [
      BottomNavigationBarItem(
          label: "home".tr,
          icon: const Icon(FontAwesomeIcons.home)
      ),
      BottomNavigationBarItem(
          label: "user".tr,
          icon: const Icon(FontAwesomeIcons.user)
      ),
    ]);
  }
}
