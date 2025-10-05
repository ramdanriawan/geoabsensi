import 'package:geoabsensi/app/data/remote/models/attendance/attendance_model.dart';
import 'package:geoabsensi/app/data/remote/models/attendance/providers/attendance_provider.dart';
import 'package:get/get.dart';

class AttendanceService extends GetxService {
  late Rx<Attendance?> attendance;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    attendance = Rx<Attendance?>(null);

    getLastUpdated();
  }

  getLastUpdated() async {
    await AttendanceProvider().findOneByUserId().then((either) {
      either.fold((ifLeft) {

      }, (ifRight) {
        attendance.value = ifRight.data!;

        attendance.refresh();
      });
    });
  }
}
