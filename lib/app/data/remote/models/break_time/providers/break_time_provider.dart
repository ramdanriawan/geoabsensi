import 'dart:async';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter/cupertino.dart';
import 'package:geoabsensi/app/data/remote/models/break_time/break_time_model.dart';
import 'package:geoabsensi/infrastructure/services/user_service.dart';
import 'package:get/get.dart';
import 'package:geoabsensi/config.dart';
import 'package:geoabsensi/core/domain/entities/input_error_entity.dart';
import 'package:geoabsensi/core/domain/entities/query_request_entity.dart';
import 'package:geoabsensi/core/domain/models/input_error_model.dart';
import 'package:geoabsensi/core/domain/models/response_model.dart';
import 'package:geoabsensi/domain/core/interfaces/full_api_interface.dart';

class BreakTimeProvider extends FullApiInterface<BreakTime> {
  BreakTimeProvider() {
    timeout = const Duration(seconds: 30);
    baseUrl = "${ConfigEnvironments.getEnvironments()['url']}/break-time";
    followRedirects = true;
  }

  @override
  Future<Either<ResponseModel<InputErrorModel>, ResponseModel<bool>>> deleteOne(
      int id) async {
    // TODO: implement deleteOne
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorModel>, ResponseModel<bool>>> storeOne(
      data,
      {File? file}) async {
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

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<BreakTime>>>
      storeOneAndGetData(t, {File? file}) async {
    try {
      var response = await post<dynamic>(
        '',
        FormData({
          ...t.toJson(),
        }),
        headers: {
          "Authorization": "Bearer ${UserService.getUserToken()!.accessToken!}",
        },
      );

      ResponseModel<BreakTime> responseBodySuccess;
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
            return BreakTime.fromJson(data);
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

    // TODO: implement storeOneAndGetData
    throw UnimplementedError();
  }

  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<BreakTime>>>
      endBreakTime(t, {File? file}) async {
    try {
      var response = await post<dynamic>(
        '/end',
        FormData({
          ...t.toJson(),
        }),
        headers: {
          "Authorization": "Bearer ${UserService.getUserToken()!.accessToken!}",
        },
      );

      ResponseModel<BreakTime> responseBodySuccess;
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
            return BreakTime.fromJson(data);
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

    // TODO: implement storeOneAndGetData
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>>
      storeOneMultipleFilesStreamAnd(t, {List<File> files = const []}) {
    // TODO: implement storeOneMultipleFilesStreamAnd
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>>
      updateOneMultipleFilesStreamAndGet(t, {List<File> files = const []}) {
    // TODO: implement updateOneMultipleFilesStreamAndGet
    throw UnimplementedError();
  }

  @override
  Future<
      Either<ResponseModel<InputErrorEntity>,
          ResponseModel<List<BreakTime>?>>> findAll(
      QueryRequestDatatableEntity queryRequestEntity) async {
    try {
      var response = await get<dynamic>(
        '',
        headers: {
          "Authorization": "Bearer ${UserService.getUserToken()!.accessToken!}"
        },
      );

      ResponseModel<List<BreakTime>> responseBodySuccess;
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
            return (json['data'] as List).map((value) {
              return BreakTime.fromJson(value);
            }).toList();
          });
//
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

    // TODO: implement findAll
    throw UnimplementedError();

    // TODO: implement findAll
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<BreakTime?>>>
      findOne(int id) {
    // TODO: implement findOne
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<BreakTime?>>>
      storeOneMultipleFilesStreamAndGetData(t, {List<File> files = const []}) {
    // TODO: implement storeOneMultipleFilesStreamAndGetData
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<BreakTime>>>
      storeOneStreamAndGetData(t, {File? file}) {
    // TODO: implement storeOneStreamAndGetData
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<BreakTime>>>
      updateOneAndGetData(t, {File? file}) {
    // TODO: implement updateOneAndGetData
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<BreakTime>>>
      updateOneMultipleFilesAndGetData(t, {List<File> files = const []}) {
    // TODO: implement updateOneMultipleFilesAndGetData
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<BreakTime>>>
      updateOneMultipleFilesStreamAndGetData(t, {List<File> files = const []}) {
    // TODO: implement updateOneMultipleFilesStreamAndGetData
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<BreakTime>>>
      updateOneStreamAndGetData(t, {File? file}) {
    // TODO: implement updateOneStreamAndGetData
    throw UnimplementedError();
  }

  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<BreakTime>>>
      findOneByUserId() async {
    try {
      var response = await get<dynamic>(
        '/find-by-user-id',
        headers: {
          "Authorization": "Bearer ${UserService.getUserToken()!.accessToken!}"
        },
      );

      ResponseModel<BreakTime> responseBodySuccess;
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
            return BreakTime.fromJson(data);
          });
//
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

    // TODO: implement storeOneAndGetData
    throw UnimplementedError();
  }

  @override
  Future<
      Either<ResponseModel<InputErrorEntity>,
          ResponseModel<List<BreakTime>?>>> history(
      QueryRequestDatatableEntity queryRequestEntity) async {
    try {
      var response = await get<dynamic>(
        '/history/find-all-by-current-user',
        headers: {
          "Authorization": "Bearer ${UserService.getUserToken()!.accessToken!}"
        },
      );

      ResponseModel<List<BreakTime>> responseBodySuccess;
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
            return (json['data'] as List).map((value) {
              return BreakTime.fromJson(value);
            }).toList();
          });
//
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

    // TODO: implement findAll
    throw UnimplementedError();

    // TODO: implement findAll
    throw UnimplementedError();
  }

}
