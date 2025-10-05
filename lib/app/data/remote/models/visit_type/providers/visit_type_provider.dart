import 'dart:async';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter/cupertino.dart';
import 'package:geoabsensi/app/data/remote/models/visit_type/visit_type_model.dart';
import 'package:geoabsensi/infrastructure/services/user_service.dart';
import 'package:get/get.dart';
import 'package:geoabsensi/config.dart';
import 'package:geoabsensi/core/domain/entities/input_error_entity.dart';
import 'package:geoabsensi/core/domain/entities/query_request_entity.dart';
import 'package:geoabsensi/core/domain/models/input_error_model.dart';
import 'package:geoabsensi/core/domain/models/response_model.dart';
import 'package:geoabsensi/domain/core/interfaces/full_api_interface.dart';

class VisitTypeProvider extends FullApiInterface<VisitType> {
  VisitTypeProvider() {
    timeout = const Duration(seconds: 30);
    baseUrl = "${ConfigEnvironments.getEnvironments()['url']}/visit-type";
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
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<VisitType>>>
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

      ResponseModel<VisitType> responseBodySuccess;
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
            return VisitType.fromJson(data);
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

  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<VisitType>>>
      endVisitType(t, {File? file}) async {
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

      ResponseModel<VisitType> responseBodySuccess;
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
            return VisitType.fromJson(data);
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
          ResponseModel<List<VisitType>?>>> findAll(
      QueryRequestDatatableEntity queryRequestEntity) async {
    try {
      var response = await get<dynamic>(
        '/find-all',
        headers: {
          "Authorization": "Bearer ${UserService.getUserToken()!.accessToken!}"
        },
      );

      ResponseModel<List<VisitType>> responseBodySuccess;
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
              return VisitType.fromJson(value);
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
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<VisitType?>>>
      findOne(int id) {
    // TODO: implement findOne
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<VisitType?>>>
      storeOneMultipleFilesStreamAndGetData(t, {List<File> files = const []}) {
    // TODO: implement storeOneMultipleFilesStreamAndGetData
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<VisitType>>>
      storeOneStreamAndGetData(t, {File? file}) {
    // TODO: implement storeOneStreamAndGetData
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<VisitType>>>
      updateOneAndGetData(t, {File? file}) {
    // TODO: implement updateOneAndGetData
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<VisitType>>>
      updateOneMultipleFilesAndGetData(t, {List<File> files = const []}) {
    // TODO: implement updateOneMultipleFilesAndGetData
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<VisitType>>>
      updateOneMultipleFilesStreamAndGetData(t, {List<File> files = const []}) {
    // TODO: implement updateOneMultipleFilesStreamAndGetData
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<VisitType>>>
      updateOneStreamAndGetData(t, {File? file}) {
    // TODO: implement updateOneStreamAndGetData
    throw UnimplementedError();
  }

  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<VisitType>>>
      findOneByUserId() async {
    try {
      var response = await get<dynamic>(
        '/find-by-user-id',
        headers: {
          "Authorization": "Bearer ${UserService.getUserToken()!.accessToken!}"
        },
      );

      ResponseModel<VisitType> responseBodySuccess;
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
            return VisitType.fromJson(data);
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
          ResponseModel<List<VisitType>?>>> history(
      QueryRequestDatatableEntity queryRequestEntity) async {
    try {
      var response = await get<dynamic>(
        '/history/find-all-by-current-user',
        headers: {
          "Authorization": "Bearer ${UserService.getUserToken()!.accessToken!}"
        },
      );

      ResponseModel<List<VisitType>> responseBodySuccess;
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
              return VisitType.fromJson(value);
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
