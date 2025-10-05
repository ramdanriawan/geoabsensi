import 'package:equatable/equatable.dart';

class InputErrorEntity extends Equatable {
  final Map<String, List<String>> errors;

  const InputErrorEntity(this.errors);

  List<String>? getErrors(String field) {
    return errors[field];
  }

  bool hasError(String field) {
    return errors.containsKey(field) && errors[field]!.isNotEmpty;
  }

  String getErrorsString() {
    var errorsString = "";

    errors.forEach((key, listvalue) {
      for (var value in listvalue) {
        errorsString += "$key: $value\r\n";
      }
    });

    return errorsString;
  }

  @override
  // TODO: implement props
  List<Object?> get props => [errors];
}
