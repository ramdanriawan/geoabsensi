import 'package:detect_fake_location/detect_fake_location.dart';
import 'package:geoabsensi/core/helpers/util.dart';
import 'package:geoabsensi/infrastructure/services/application_service.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';

class GeolocatorService extends GetxService {
  RxDouble lat = 0.00.obs;
  RxDouble lng = 0.00.obs;
  RxDouble distanceInMeters = 0.00.obs;
  RxString distanceInMetersString = "-".obs;
  RxString address = "-".obs;

  RxBool skeletonShow = true.obs;

  var applicationService = Get.find<ApplicationService>();

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  Future<bool> distanceTooFar() async {
    await getPosition();

    return distanceInMeters.value >
        applicationService
            .application.value!.application!.maximumRadiusInMeters!;
  }

  Future<void> getPosition() async {
    await util
        .determinePosition(Get.context!)
        .then((position) async {
          bool isFakeLocation = await DetectFakeLocation().detectFakeLocation();
          if (isFakeLocation) {
            util.showDialogOk(
                Get.context!, 'alert'.tr, "fake_location_detected".tr);

            return;
          }

          lat.value = position!.latitude;
          lng.value = position.longitude;
          address.value = await _getAddressFromLatLng(lat.value, lng.value);
          distanceInMeters.value = double.parse(Geolocator.distanceBetween(
                  lat.value,
                  lng.value,
                  applicationService.lat.value,
                  applicationService.lng.value)
              .toStringAsFixed(2));
          distanceInMetersString.value = "$distanceInMeters meters";

          skeletonShow.value = false;

          lat.refresh();
          lng.refresh();
          address.refresh();
          distanceInMeters.refresh();
          distanceInMetersString.refresh();
          skeletonShow.refresh();
        })
        .onError((e, st) {})
        .catchError((e) {});
  }

  Future<String> _getAddressFromLatLng(double lat, double lng) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(lat, lng);

      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        return '${place.street}, ${place.locality}';
      }
      return "-";
    } catch (e) {
      e.printError();

      return "-";
    }
  }
}
