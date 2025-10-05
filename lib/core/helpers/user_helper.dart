import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:geoabsensi/config.dart';

class UserHelper {
  static dynamic decodeJwtToken(String token) {
    try {
      // Verify a token
      final jwt = JWT.verify(token, SecretKey(ConfigEnvironments.getEnvironments()['secretKey']!));

      return JWT.decode(token).payload;
    } on JWTExpiredException {
      return null;
    } on Exception {
      return null;
    }
  }
}
