import 'package:geoabsensi/app/data/remote/models/motivational/providers/motivational_provider.dart';
import 'package:get/get.dart';

class MotivationalController extends GetxController {
  //TODO: Implement MotivationalController
  Rx<String> lastMotivation = Rx<String>("lorem ipsum dolor sit atmet current string.");
  Rx<bool> show = Rx<bool>(true);

  final count = 0.obs;

  @override
  void onInit() {
    getLast();

    super.onInit();
  }

  void getLast() {
    Future.delayed(Duration(seconds: 1), () {
      MotivationalProvider().last().then((either) {
        either.fold((ifLeft) {
          show.value = true;
          lastMotivation.value = ifLeft.data!.getErrorsString();
        }, (ifRight) {
          show.value = false;
          lastMotivation.value = ifRight.data!.word!;

          show.refresh();
        });
      });
    });
  }
}
