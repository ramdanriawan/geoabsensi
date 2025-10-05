import 'package:geoabsensi/app/data/remote/models/user_shift/providers/user_shift_provider.dart';
import 'package:get/get.dart';

class UserShiftController extends GetxController {
  Rx<String> startHourMinuteString = Rx<String>("00:00");
  Rx<String> endHourMinuteString = Rx<String>("00:00");
  Rx<String> shiftName = Rx<String>("loading".tr);
  Rx<bool> show = Rx<bool>(true);

  @override
  void onInit() {
    findOneByUserLogin();

    super.onInit();
  }

  void findOneByUserLogin() {
    Future.delayed(Duration(seconds: 1), () {
      UserShiftProvider().findOneByUserLogin().then((either) {
        either.fold((ifLeft) {
          show.value = true;
          startHourMinuteString.value = ifLeft.data!.getErrorsString();
        }, (ifRight) {
          show.value = false;
          shiftName.value = ifRight.data!.shift!.name!;
          startHourMinuteString.value = ifRight.data!.shift!.startTimeDateTime!.hourMinuteString!;
          endHourMinuteString.value = ifRight.data!.shift!.endTimeDateTime!.hourMinuteString!;

          show.refresh();
        });
      });
    });
  }
}
