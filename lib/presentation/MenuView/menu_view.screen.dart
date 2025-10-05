import 'package:flutter/material.dart';
import 'package:geoabsensi/presentation/Account/account.screen.dart';
import 'package:geoabsensi/presentation/MenuView/controllers/menu_view.controller.dart';
import 'package:geoabsensi/presentation/PaySlip/pay_slip.screen.dart';
import 'package:geoabsensi/presentation/Recape/recape.screen.dart';
import 'package:geoabsensi/presentation/History/history.screen.dart';
import 'package:geoabsensi/presentation/Home/home.screen.dart';

import 'package:get/get.dart';

import '../../infrastructure/services/theme_service.dart';
import '../../infrastructure/theme/color_scheme.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

class MenuViewScreen extends StatefulWidget {
  const MenuViewScreen({super.key});

  @override
  State<MenuViewScreen> createState() => _MenuViewScreenState();
}

class _MenuViewScreenState extends State<MenuViewScreen> {
  var themeService = Get.find<ThemeService>();
  var menuViewController = Get.put(MenuViewController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PersistentTabView(
        tabs: [
          PersistentTabConfig(
            screen: const HomeScreen(),
            item: ItemConfig(
                icon: const Icon(Icons.home),
                title: "home".tr,
                activeForegroundColor:
                    AppColors.white),
          ),
          PersistentTabConfig(
            screen: const PaySlipScreen(),
            item: ItemConfig(
                icon: const Icon(Icons.receipt_long),
                title: "payslip".tr,
                activeForegroundColor:
                    AppColors.white),
          ),
          PersistentTabConfig(
            screen: const RecapeScreen(),
            item: ItemConfig(
              activeForegroundColor:
                  AppColors.white,
              icon: Icon(
                Icons.description,
              ),
              title: "recape".tr,
            ),
          ),
          PersistentTabConfig(
            screen: const HistoryScreen(),
            item: ItemConfig(
              activeForegroundColor:
                  AppColors.white,
              icon: Icon(
                Icons.history,
              ),
              title: "history".tr,
            ),
          ),
          PersistentTabConfig(
            screen:  AccountScreen(),
            item: ItemConfig(
              activeForegroundColor:
                  AppColors.white,
              icon: Icon(
                Icons.person,
              ),
              title: "account".tr,
            ),
          ),
        ],
        navBarBuilder: (navBarConfig) {
          return Style1BottomNavBar(
            navBarDecoration: NavBarDecoration(
                color: themeService.getDefaultThemeData()!.colorScheme.primary),
            navBarConfig: navBarConfig
          );
        },
      ),
    );
  }
}
