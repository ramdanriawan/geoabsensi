import 'package:get/get.dart';

import '../../../../presentation/MenuView/controllers/menu_view.controller.dart';

class MenuViewControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MenuViewController>(
      () => MenuViewController(),
    );
  }
}
