import 'package:geoabsensi/app/data/remote/models/application/providers/application_provider.dart';
import 'package:get/get.dart';

class CurrentDateController extends GetxController {
  Rx<bool> show = Rx<bool>(true);
  Rx<String> dayDateMonth = Rx<String>("00:00:00");

  @override
  void onInit() {
    loadCurrentDate();

    super.onInit();
  }

  void loadCurrentDate() {
    Future.delayed(Duration(seconds: 1), () {
      ApplicationProvider().info().then((either) {
        either.fold((ifLeft) {
          show.value = true;
          dayDateMonth.value = ifLeft.data!.getErrorsString();
        }, (ifRight) {
          show.value = false;
          dayDateMonth.value =
              ifRight.data!.datetime!.dayDateMonthHuman!;

          show.refresh();
        });
      });
    });
  }
}
