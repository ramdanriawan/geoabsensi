import 'package:geoabsensi/app/data/remote/models/application/application_info_model.dart';
import 'package:geoabsensi/app/data/remote/models/application/providers/application_provider.dart';
import 'package:get/get.dart';

class ApplicationService extends GetxService {
   Rx<ApplicationInfo?> application = Rx<ApplicationInfo?>(null);
   Rx<double> lat = Rx<double>(0);
   Rx<double> lng = Rx<double>(0);

   Rx<String> hourMinuteString = Rx<String>("----");
   Rx<bool> hourMinuteStringSkeleton = Rx<bool>(true);


  @override
  void onReady() {
    // TODO: implement onReady
    super.onReady();

    getApplication();
  }

  void getApplication() {
    ApplicationProvider().info().then((either) {
      either.fold((ifLeft) {

      }, (ifRight) {
        application.value = ifRight.data!;

        hourMinuteString.value = application.value!.datetime!.hourMinuteString!;
        hourMinuteStringSkeleton.value = false;

        lat.value = application.value!.organization!.lat!;
        lng.value = application.value!.organization!.lng!;


        hourMinuteString.refresh();
        hourMinuteStringSkeleton.refresh();
        lat.refresh();
        lng.refresh();
      });
    });
  }


}