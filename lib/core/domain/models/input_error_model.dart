import 'package:geoabsensi/core/domain/entities/input_error_entity.dart';

class InputErrorModel extends InputErrorEntity {

  const InputErrorModel(super.errors);

  // Convert from JSON
  factory InputErrorModel.fromJson(Map<String, dynamic> json) {
    Map<String, List<String>> errors = {};

    json.forEach((key, value) {
      if (value is List) {
        errors[key] = List<String>.from(value.map((e) => e.toString()));
      }
    });

    return InputErrorModel(errors);
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return errors.map((key, value) => MapEntry(key, value));
  }
}
