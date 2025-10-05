import 'package:dartz/dartz.dart';
import 'package:geoabsensi/app/data/remote/providers/user_provider.dart';

class DeactivateUserUseCase extends UserProvider {
  Future<Either> call(String userId) async {
    try {
      // var userModel = [];

      // return updateOne();
      return const Right("Success");
    } catch (error) {
      return const Left("Failed");
    }
  }
}