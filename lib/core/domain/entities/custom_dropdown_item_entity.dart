import 'package:equatable/equatable.dart';

class CustomDropdownItemEntity<T> extends Equatable {
  int? id;
  String? text;
  bool isActive = false;
  T? object;

  CustomDropdownItemEntity({
    this.id,
    this.text,
    this.isActive = false,
    this.object,
  });

  @override
  // TODO: implement props
  List<Object?> get props => [id];

}
