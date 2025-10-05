import 'package:geoabsensi/app/data/remote/models/recape/recape_model.dart';
import 'package:geoabsensi/infrastructure/dal/services/RecapeService.dart';
import 'package:get/get.dart';

class RecapeController extends GetxController {
  //TODO: Implement RecapeController

  RxBool recapeSkeletonIsShow = true.obs;

  late Rx<Recape?> recape = Rx<Recape?>(null);

  var recapeService = Get.find<RecapeService>();



  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    recape.value = recapeService.recape.value;
    recapeSkeletonIsShow.value = false;
    recapeService.recape.listen((newValue) {
      recape.value = newValue;
      recapeSkeletonIsShow.value = false;

      recape.refresh();
      recapeSkeletonIsShow.refresh();
    });
  }

  // void goToDetail(Recape item) {
  //   recapeDetailController.setRecapeById(item.id!);
  //
  //   Get.toNamed(Routes.PAY_SLIP_DETAIL);
  // }
}
