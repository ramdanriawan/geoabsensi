import 'dart:async';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:geoabsensi/app/data/remote/models/nation/nation_model.dart';
import 'package:geoabsensi/core/domain/entities/input_error_entity.dart';
import 'package:geoabsensi/core/domain/entities/query_request_entity.dart';
import 'package:geoabsensi/core/domain/models/input_error_model.dart';
import 'package:geoabsensi/core/domain/models/response_model.dart';
import 'package:geoabsensi/domain/core/interfaces/full_api_interface.dart';
import 'package:geoabsensi/domain/repositories/nation_repository.dart';
import 'package:get/get.dart';

class NationProvider extends FullApiInterface implements NationRepository {
  NationProvider() {
    timeout = const Duration(seconds: 30);
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>>
      deleteOne(int id) async {
    var response =
        await delete("http://192.168.183.65:3000/whatsapp/test", headers: {});

    if (response.statusCode != HttpStatus.ok &&
        response.statusCode != HttpStatus.badRequest) {
      return left(ResponseModel<InputErrorModel>(
          success: false,
          message: response.statusText,
          data: InputErrorModel({
            "error": [response.statusText!]
          })));
    } else if (response.statusCode == HttpStatus.badRequest) {
      return left(
          ResponseModel<InputErrorModel>.fromJson(response.body!, (data) {
        if (data != null) {
          return InputErrorModel.fromJson(data);
        }

        return InputErrorModel({
          "error": [response.body!['message']]
        });
      }));
    }

    return right(ResponseModel<bool?>.fromJson(response.body!, (data) {
      if (data == null) {
        return null;
      }

      return data;
    }));

    // TODO: implement deleteOne
    throw UnimplementedError();
  }

  @override
  Future<
      Either<ResponseModel<InputErrorModel>,
          ResponseModel<List<NationModel>?>>> findAll(
      QueryRequestDatatableEntity queryRequestEntity) async {
    var response =
        await get("http://192.168.183.65:3000/whatsapp/test", headers: {});

    if (response.statusCode != HttpStatus.ok &&
        response.statusCode != HttpStatus.badRequest) {
      return left(ResponseModel<InputErrorModel>(
          success: false,
          message: response.statusText,
          data: InputErrorModel({
            "error": [response.statusText!]
          })));
    } else if (response.statusCode == HttpStatus.badRequest) {
      return left(
          ResponseModel<InputErrorModel>.fromJson(response.body!, (data) {
        if (data != null) {
          return InputErrorModel.fromJson(data);
        }

        return InputErrorModel({
          "error": [response.body!['message']]
        });
      }));
    }

    return right(
        ResponseModel<List<NationModel>?>.fromJson(response.body!, (data) {
      if (data == null) {
        return null;
      }

      return (data as List).map((e) => NationModel.fromJson(e)).toList();
    }));
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<NationModel?>>>
      findOne(int id) async {
    var response =
        await get("http://192.168.183.65:3000/whatsapp/test/$id", headers: {});

    if (response.statusCode != HttpStatus.ok &&
        response.statusCode != HttpStatus.badRequest) {
      return left(ResponseModel<InputErrorModel>(
          success: false,
          message: response.statusText,
          data: InputErrorModel({
            "error": [response.statusText!]
          })));
    } else if (response.statusCode == HttpStatus.badRequest) {
      return left(
          ResponseModel<InputErrorModel>.fromJson(response.body!, (data) {
        if (data != null) {
          return InputErrorModel.fromJson(data);
        }

        return InputErrorModel({
          "error": [response.body!['message']]
        });
      }));
    }

    return right(ResponseModel<NationModel?>.fromJson(response.body!, (data) {
      if (data == null) {
        return null;
      }

      return NationModel.fromJson(data);
    }));

    // TODO: implement findOne
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>>
      storeOne(t, {File? file}) async {
    var response = await post("http://192.168.183.65:3000/whatsapp/test",
        FormData({'file': MultipartFile(file, filename: "file_path")}),
        headers: {});

    if (response.statusCode != HttpStatus.ok &&
        response.statusCode != HttpStatus.badRequest) {
      return left(ResponseModel<InputErrorModel>(
          success: false,
          message: response.statusText,
          data: InputErrorModel({
            "error": [response.statusText!]
          })));
    } else if (response.statusCode == HttpStatus.badRequest) {
      return left(
          ResponseModel<InputErrorModel>.fromJson(response.body!, (data) {
        if (data != null) {
          return InputErrorModel.fromJson(data);
        }

        return InputErrorModel({
          "error": [response.body!['message']]
        });
      }));
    }

    return right(ResponseModel<bool?>.fromJson(response.body!, (data) {
      if (data == null) {
        return null;
      }

      return data;
    }));

    // TODO: implement storeOne
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>>
      storeOneMultipleFiles(t, {List<File> files = const []}) async {
    // Create FormData
    final form = FormData({});

    // Add each file to the form data
    for (int i = 0; i < files.length; i++) {
      final file = files[i];
      form.files.add(
        MapEntry(
          'files', // the name of the field in the form
          MultipartFile(file, filename: file.path.split('').last),
        ),
      );
    }

    var response = await post("http://192.168.183.65:3000/whatsapp/test", form,
        headers: {});

    if (response.statusCode != HttpStatus.ok &&
        response.statusCode != HttpStatus.badRequest) {
      return left(ResponseModel<InputErrorModel>(
          success: false,
          message: response.statusText,
          data: InputErrorModel({
            "error": [response.statusText!]
          })));
    } else if (response.statusCode == HttpStatus.badRequest) {
      return left(
          ResponseModel<InputErrorModel>.fromJson(response.body!, (data) {
        if (data != null) {
          return InputErrorModel.fromJson(data);
        }

        return InputErrorModel({
          "error": [response.body!['message']]
        });
      }));
    }

    return right(ResponseModel<bool?>.fromJson(response.body!, (data) {
      if (data == null) {
        return null;
      }

      return data;
    }));

    // TODO: implement storeOneMultipleFiles
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>>
      updateOne(t, {File? file}) async {
    var response = await post("http://192.168.183.65:3000/whatsapp/test",
        FormData({'file': MultipartFile(file, filename: "file_path")}),
        headers: {});

    if (response.statusCode != HttpStatus.ok &&
        response.statusCode != HttpStatus.badRequest) {
      return left(ResponseModel<InputErrorModel>(
          success: false,
          message: response.statusText,
          data: InputErrorModel({
            "error": [response.statusText!]
          })));
    } else if (response.statusCode == HttpStatus.badRequest) {
      return left(
          ResponseModel<InputErrorModel>.fromJson(response.body!, (data) {
        if (data != null) {
          return InputErrorModel.fromJson(data);
        }

        return InputErrorModel({
          "error": [response.body!['message']]
        });
      }));
    }

    return right(ResponseModel<bool?>.fromJson(response.body!, (data) {
      if (data == null) {
        return null;
      }

      return data;
    }));

    // TODO: implement updateOne
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>>
      updateOneMultipleFiles(t, {List<File> files = const []}) async {
    // Create FormData
    final form = FormData({});

    // Add each file to the form data
    for (int i = 0; i < files.length; i++) {
      final file = files[i];
      form.files.add(
        MapEntry(
          'files', // the name of the field in the form
          MultipartFile(file, filename: file.path.split('').last),
        ),
      );
    }

    var response = await post("http://192.168.183.65:3000/whatsapp/test", form,
        headers: {});

    if (response.statusCode != HttpStatus.ok &&
        response.statusCode != HttpStatus.badRequest) {
      return left(ResponseModel<InputErrorModel>(
          success: false,
          message: response.statusText,
          data: InputErrorModel({
            "error": [response.statusText!]
          })));
    } else if (response.statusCode == HttpStatus.badRequest) {
      return left(
          ResponseModel<InputErrorModel>.fromJson(response.body!, (data) {
        if (data != null) {
          return InputErrorModel.fromJson(data);
        }

        return InputErrorModel({
          "error": [response.body!['message']]
        });
      }));
    }

    return right(ResponseModel<bool?>.fromJson(response.body!, (data) {
      if (data == null) {
        return null;
      }

      return data;
    }));

    // TODO: implement updateOneMultipleFiles
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>>
      storeOneMultipleFilesStream(t, {List<File> files = const []}) {
    // TODO: implement storeOneMultipleFilesStream
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>>
      storeOneStream(t, {File? file}) {
    // TODO: implement storeOneStream
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>>
      updateOneMultipleFilesStream(t, {List<File> files = const []}) {
    // TODO: implement updateOneMultipleFilesStream
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>>
      updateOneStream(t, {File? file}) {
    // TODO: implement updateOneStream
    throw UnimplementedError();
  }

  @override
  getSource() {
    // TODO: implement getSource
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>> storeOneAndGetData(t, {File? file}) {
    // TODO: implement storeOneAndGetData
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>> storeOneMultipleFilesStreamAndGetData(t, {List<File> files = const []}) {
    // TODO: implement storeOneMultipleFilesStreamAndGetData
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>> storeOneStreamAndGetData(t, {File? file}) {
    // TODO: implement storeOneStreamAndGetData
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>> updateOneAndGetData(t, {File? file}) {
    // TODO: implement updateOneAndGetData
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>> updateOneMultipleFilesAndGetData(t, {List<File> files = const []}) {
    // TODO: implement updateOneMultipleFilesAndGetData
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>> updateOneMultipleFilesStreamAndGetData(t, {List<File> files = const []}) {
    // TODO: implement updateOneMultipleFilesStreamAndGetData
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>> updateOneStreamAndGetData(t, {File? file}) {
    // TODO: implement updateOneStreamAndGetData
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>> storeOneMultipleFilesStreamAnd(t, {List<File> files = const []}) {
    // TODO: implement storeOneMultipleFilesStreamAnd
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>> updateOneMultipleFilesStreamAndGet(t, {List<File> files = const []}) {
    // TODO: implement updateOneMultipleFilesStreamAndGet
    throw UnimplementedError();
  }
}
