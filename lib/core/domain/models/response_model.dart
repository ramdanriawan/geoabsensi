import 'package:geoabsensi/core/domain/entities/response_entity.dart';

class ResponseModel<T> extends ResponseAdapterEntity<T> {
  ResponseModel({
    required super.success,
    super.message,
    super.pageTotal,
    super.recordsTotal,
    super.recordsFiltered,
    super.data,
  });

  // Factory method to create a model from JSON
  factory ResponseModel.fromJson(
      Map<String, dynamic> json, T Function(dynamic) fromJsonT) {


    return ResponseModel(
      success: json['success'] as bool,
      message: json['message'] as String?,
      pageTotal: (json['pageTotal'] as int?) ?? 0,
      recordsTotal: (json['recordsTotal'] as int?) ?? 0,
      recordsFiltered: (json['recordsFiltered'] as int?) ?? 0,

      data: json.containsKey('data') ? fromJsonT(json['data']) : null,
    );
  }

  // Method to convert model to JSON
  Map<String, dynamic> toJson(dynamic Function(T) toJsonT) {
    return {
      'success': success,
      'message': message,
      'pageTotal': pageTotal,
      'recordsTotal': recordsTotal,
      'recordsFiltered': recordsFiltered,
      'data': data != null ? toJsonT(data as T) : null,
    };
  }
}
