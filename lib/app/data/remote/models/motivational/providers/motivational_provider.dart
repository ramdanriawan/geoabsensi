import 'dart:async';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:geoabsensi/infrastructure/services/user_service.dart';
import 'package:get/get.dart';
import 'package:geoabsensi/app/data/remote/models/motivational/motivational_model.dart';
import 'package:geoabsensi/config.dart';
import 'package:geoabsensi/core/domain/entities/input_error_entity.dart';
import 'package:geoabsensi/core/domain/entities/query_request_entity.dart';
import 'package:geoabsensi/core/domain/models/input_error_model.dart';
import 'package:geoabsensi/core/domain/models/response_model.dart';
import 'package:geoabsensi/domain/core/interfaces/full_api_interface.dart';

class MotivationalProvider extends FullApiInterface {
  MotivationalProvider() {
    timeout = const Duration(seconds: 30);
    baseUrl = ConfigEnvironments.getEnvironments()['url'];
  }

  @override
  Future<Either<ResponseModel<InputErrorModel>, ResponseModel<bool>>> deleteOne(
      int id) async {
    try {
      var queryRequest = QueryRequestDatatableEntity(start: 10, limit: 20);

      var response = await delete<ResponseModel>("/motivational/delete/$id",
          contentType: "application/json", decoder: (json) {
        return ResponseModel.fromJson(json, (data) {
          if (!json['success']) {
            if (json['data'] != null && json['data'] is Map) {
              return InputErrorModel.fromJson(
                  json['data']); // ini kalau errornya map
            }

            if (json['data'] != null && json['data'] is String) {
              return InputErrorModel({
                "error": [json['data']]
              });
            }
          }

          return data as bool;
        });
      }, headers: {
        HttpHeaders.contentTypeHeader: ContentType.json.value,
        HttpHeaders.authorizationHeader: "Bearer lsdkjflksdjf",
      });

      if (response.statusCode != HttpStatus.ok &&
          response.statusCode != HttpStatus.badRequest) {
        return left(ResponseModel<InputErrorModel>(
            success: false,
            message: response.statusText,
            data: InputErrorModel({
              "error": [response.statusText!]
            })));
      } else if (response.statusCode == HttpStatus.badRequest) {
        return left(response.body as ResponseModel<InputErrorModel>);
      }

      return right(response.body as ResponseModel<bool>);
    } catch (error, stack) {
      error.printError();

      stack.printError();

      return left(ResponseModel<InputErrorModel>(
          success: false,
          message: error.toString(),
          data: InputErrorModel({
            "error": [error.toString()]
          })));
    }

    // TODO: implement deleteOne
    throw UnimplementedError();
  }

  @override
  Future<
      Either<ResponseModel<InputErrorModel>,
          ResponseModel<List<InputErrorModel>>>> findAll(
      QueryRequestDatatableEntity queryRequestEntity) async {
    // TODO: implement findAll
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorModel>, ResponseModel>> findOne(
      int id) {
    // TODO: implement findOne
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorModel>, ResponseModel<bool>>> storeOne(
      t,
      {File? file}) {
    // TODO: implement storeOne
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorModel>, ResponseModel<bool>>>
      storeOneMultipleFiles(t, {List<File> files = const []}) {
    // TODO: implement storeOneMultipleFiles
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorModel>, ResponseModel<bool>>> updateOne(
      t,
      {File? file}) {
    // TODO: implement updateOne
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorModel>, ResponseModel<bool>>>
      updateOneMultipleFiles(t, {List<File> files = const []}) {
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
  void connectToWebSocket() {
    // TODO: implement connectToWebSocket
  }

  Future<Either<ResponseModel<InputErrorModel>, ResponseModel<Motivational>>>
      last() async {
    String apiEndpoint = "/motivational/last";

    try {
      var response = await post<dynamic>(apiEndpoint, null, headers: {
        "Authorization": "Bearer ${UserService.getUserToken()!.accessToken!}"
      });

      ResponseModel<Motivational> responseBodySuccess;
      ResponseModel<InputErrorModel> responseBodyError;

      // kalau responnya di balikin / gak ada error server
      if (response.statusCode == HttpStatus.ok ||
          response.statusCode == HttpStatus.badRequest) {
        var json = response.body! as Map<String, dynamic>;

        if (response.statusCode == HttpStatus.badRequest) {
          responseBodyError = ResponseModel.fromJson(json, (data) {
            dynamic errorMessage = json['data'] ?? json['message'];

            if (errorMessage != null && errorMessage is Map) {
              return InputErrorModel.fromJson(errorMessage
                  as Map<String, dynamic>); // ini kalau errornya map
            }

            return InputErrorModel({
              "error": [errorMessage]
            });
          });

          return left(responseBodyError);
        }

        if (response.statusCode == HttpStatus.ok) {
          responseBodySuccess = ResponseModel.fromJson(json, (data) {
            return Motivational.fromJson(json['data']);
          });

          return right(responseBodySuccess);
        }
      }

      return left(ResponseModel<InputErrorModel>(
          success: false,
          message: response.statusText,
          data: InputErrorModel({
            "error": [response.statusText!]
          })));
    } catch (error, stack) {
      error.printError();
      stack.printError();

      return left(ResponseModel<InputErrorModel>(
          success: false,
          message: error.toString(),
          data: InputErrorModel({
            "error": [error.toString()]
          })));
    }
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
