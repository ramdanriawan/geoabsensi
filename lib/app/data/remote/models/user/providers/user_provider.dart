import 'dart:async';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:geoabsensi/app/data/local/models/user/user_token_model.dart';
import 'package:geoabsensi/app/data/remote/models/user/user_model.dart';
import 'package:geoabsensi/config.dart';
import 'package:geoabsensi/core/domain/entities/input_error_entity.dart';
import 'package:geoabsensi/core/domain/entities/query_request_entity.dart';
import 'package:geoabsensi/core/domain/models/input_error_model.dart';
import 'package:geoabsensi/core/domain/models/response_model.dart';
import 'package:geoabsensi/domain/core/interfaces/full_api_interface.dart';
import 'package:geoabsensi/infrastructure/services/user_service.dart';
import 'package:path/path.dart';

class UserProvider extends FullApiInterface {
  UserProvider() {
    timeout = const Duration(seconds: 30);
    baseUrl = ConfigEnvironments.getEnvironments()['url'];
  }

  @override
  Future<Either<ResponseModel<InputErrorModel>, ResponseModel<bool>>> deleteOne(
      int id) async {
    try {
      var queryRequest = QueryRequestDatatableEntity(start: 10, limit: 20);

      var response = await delete<ResponseModel>("/user/delete/$id",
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

  Future<Either<ResponseModel<InputErrorModel>, ResponseModel<User>>>
      me() async {
    String apiEndpoint = "/user/me";

    try {
      var response = await post<dynamic>(apiEndpoint, null, headers: {
        "Authorization": "Bearer ${UserService.getUserToken()!.accessToken!}"
      });

      ResponseModel<User> responseBodySuccess;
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
            return User.fromJson(json['data']);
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

  Future<Either<ResponseModel<InputErrorModel>, ResponseModel<UserTokenModel>>>
      login(
          {required String email,
          required String password,
          required String display}) async {
    String apiEndpoint = "/user/login";

    try {
      var response = await post<dynamic>(
        apiEndpoint,
        {"email": email, "password": password, "display": display},
      );

      ResponseModel<UserTokenModel> responseBodySuccess;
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
            return UserTokenModel.fromJson(json['data']);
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

  Future<Either<ResponseModel<InputErrorModel>, ResponseModel<String>>>
      sendResetPasswordLink(
          {required String email, required String newPassword}) async {
    String apiEndpoint = "/user/sendResetPasswordLink";

    try {
      var response = await post<dynamic>(
        apiEndpoint,
        {"email": email, "newPassword": newPassword},
      );

      ResponseModel<String> responseBodySuccess;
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
            return json['message'];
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

  Future<Either<ResponseModel<InputErrorModel>, ResponseModel<String>>>
      logout() async {
    String apiEndpoint = "/user/logout";

    try {
      var response = await post<dynamic>(apiEndpoint, {}, headers: {
        "Authorization": "Bearer ${UserService.getUserToken()!.accessToken!}"
      });

      ResponseModel<String> responseBodySuccess;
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
            return json['message'].toString();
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

  Future<Either<ResponseModel<InputErrorModel>, ResponseModel<UserTokenModel>>>
      createAndLoginGeneralForMobile() async {
    String apiEndpoint = "/user/createAndLoginGeneralForMobile";

    try {
      var response = await post<dynamic>(apiEndpoint, {});
      ResponseModel<UserTokenModel> responseBodySuccess;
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
            return UserTokenModel.fromJson(json['data']);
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

  Future<Either<ResponseModel<InputErrorModel>, ResponseModel<UserTokenModel>>>
      registerAsStudent(
          {String? username,
          String? email,
          String? name,
          File? profile_picture,
          File? ktp,
          File? ktm,
          File? kk,
          File? npwp,
          File? passbook,
          File? bpjs,
          String? password,
          String? password_confirmation}) async {
    String apiEndpoint = "/user/registerAsStudent";

    try {
      var response = await post<dynamic>(
        apiEndpoint,
        FormData({
          "username": username,
          "email": email,
          "name": name,
          if (profile_picture != null)
            "profile_picture": MultipartFile(profile_picture,
                filename: basename(profile_picture.path)),
          if (ktp != null)
            "ktp": MultipartFile(ktp, filename: basename(ktp.path)),
          if (ktm != null)
            "ktm": MultipartFile(ktm, filename: basename(ktm.path)),
          if (kk != null) "kk": MultipartFile(kk, filename: basename(kk.path)),
          if (passbook != null)
            "passbook":
                MultipartFile(passbook, filename: basename(passbook.path)),
          if (npwp != null)
            "npwp": MultipartFile(npwp, filename: basename(npwp.path)),
          if (bpjs != null)
            "bpjs": MultipartFile(bpjs, filename: basename(bpjs.path)),
          "password": password,
          "password_confirmation": password_confirmation,
        }),
        headers: {},
      );

      ResponseModel<UserTokenModel> responseBodySuccess;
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
            return UserTokenModel.fromJson(json['data']);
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

  Future<Either<ResponseModel<InputErrorModel>, ResponseModel<String>>>
      updateProfile({
    String? email,
    String? name,
  }) async {
    String apiEndpoint = "/user/updateProfile";

    try {
      var response = await post<dynamic>(
        apiEndpoint,
        FormData({
          "email": email,
          "name": name,
        }),
        headers: {
          "Authorization": "Bearer ${UserService.getUserToken()!.accessToken!}"
        },
      );

      ResponseModel<String> responseBodySuccess;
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
            return json['message'].toString();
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

  Future<Either<ResponseModel<InputErrorModel>, ResponseModel<String>>>
      updateDocument({
    File? profile_picture,
    File? ktp,
    File? ktm,
    File? kk,
    File? npwp,
    File? passbook,
    File? bpjs,
  }) async {
    String apiEndpoint = "/user/updateDocument";

    try {
      var response = await post<dynamic>(
        apiEndpoint,
        FormData({
          if (profile_picture != null)
            "profile_picture": MultipartFile(profile_picture,
                filename: basename(profile_picture.path)),
          if (ktp != null)
            "ktp": MultipartFile(ktp, filename: basename(ktp.path)),
          if (ktm != null)
            "ktm": MultipartFile(ktm, filename: basename(ktm.path)),
          if (kk != null) "kk": MultipartFile(kk, filename: basename(kk.path)),
          if (passbook != null)
            "passbook":
                MultipartFile(passbook, filename: basename(passbook.path)),
          if (npwp != null)
            "npwp": MultipartFile(npwp, filename: basename(npwp.path)),
          if (bpjs != null)
            "bpjs": MultipartFile(bpjs, filename: basename(bpjs.path)),
        }),
        headers: {
          "Authorization": "Bearer ${UserService.getUserToken()!.accessToken!}"
        },
      );

      ResponseModel<String> responseBodySuccess;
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
            return json['message'];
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

  Future<Either<ResponseModel<InputErrorModel>, ResponseModel<String>>>
      updatePassword({
    String? password,
    String? password_confirmation,
  }) async {
    String apiEndpoint = "/user/updatePassword";

    try {
      var response = await post<dynamic>(
        apiEndpoint,
        FormData({
          "password": password,
          "password_confirmation": password_confirmation,
        }),
        headers: {
          "Authorization": "Bearer ${UserService.getUserToken()!.accessToken!}"
        },
      );

      ResponseModel<String> responseBodySuccess;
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
            return json['message'].toString();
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

  Future<Either<ResponseModel<InputErrorModel>, ResponseModel<String>>>
      updateNotificationSetting({
    required bool isShowTicket,
    required bool isShowBerita,
    required bool isShowPengumuman,
  }) async {
    String apiEndpoint = "/user/updateNotificationSetting";

    try {
      var response = await post<dynamic>(
        apiEndpoint,
        FormData({
          "is_show_ticket": isShowTicket ? 1 : 0,
          "is_show_berita": isShowBerita ? 1 : 0,
          "is_show_pengumuman": isShowPengumuman ? 1 : 0,
        }),
        headers: {
          "Authorization": "Bearer ${UserService.getUserToken()!.accessToken!}"
        },
      );

      ResponseModel<String> responseBodySuccess;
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
            return json['message'].toString();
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

  Future<Either<ResponseModel<InputErrorModel>, ResponseModel<String>>>
      sendMessageByContact({
    required String email,
    required String name,
    required String message,
    File? attachment1,
    File? attachment2,
  }) async {
    String apiEndpoint = "/user/sendMessageByContact";

    try {
      var response = await post<dynamic>(
        apiEndpoint,
        FormData({
          "email": email,
          "name": name,
          "message": message,
          if (attachment1 != null)
            "attachment1": MultipartFile(attachment1,
                filename: basename(attachment1.path)),
          if (attachment2 != null)
            "attachment2": MultipartFile(attachment2,
                filename: basename(attachment2.path)),
        }),
        headers: {
          "Authorization": "Bearer ${UserService.getUserToken()!.accessToken!}"
        },
      );

      ResponseModel<String> responseBodySuccess;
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
            return json['message'];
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
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>>
      storeOneAndGetData(t, {File? file}) {
    // TODO: implement storeOneAndGetData
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>>
      storeOneMultipleFilesStreamAndGetData(t, {List<File> files = const []}) {
    // TODO: implement storeOneMultipleFilesStreamAndGetData
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>>
      storeOneStreamAndGetData(t, {File? file}) {
    // TODO: implement storeOneStreamAndGetData
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>>
      updateOneAndGetData(t, {File? file}) {
    // TODO: implement updateOneAndGetData
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>>
      updateOneMultipleFilesAndGetData(t, {List<File> files = const []}) {
    // TODO: implement updateOneMultipleFilesAndGetData
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>>
      updateOneMultipleFilesStreamAndGetData(t, {List<File> files = const []}) {
    // TODO: implement updateOneMultipleFilesStreamAndGetData
    throw UnimplementedError();
  }

  @override
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>>
      updateOneStreamAndGetData(t, {File? file}) {
    // TODO: implement updateOneStreamAndGetData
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

  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<User>>>
      updatePhotoProfile(t, {File? file}) async {
    try {
      var response = await post<dynamic>(
        '/user/update-photo-profile',
        FormData({
          ...t.toJson(),
          'picture': MultipartFile(file, filename: basename(file!.path))
        }),
        headers: {
          "Authorization": "Bearer ${UserService.getUserToken()!.accessToken!}",
        },
      );

      ResponseModel<User> responseBodySuccess;
      ResponseModel<InputErrorModel> responseBodyError;

      // debugPrint(response.bodyString);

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
            return User.fromJson(data);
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
}
