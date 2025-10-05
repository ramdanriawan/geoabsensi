import 'dart:async';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:geoabsensi/core/domain/entities/input_error_entity.dart';
import 'package:geoabsensi/core/domain/entities/query_request_entity.dart';
import 'package:geoabsensi/core/domain/models/response_model.dart';
import 'package:get/get.dart';

abstract class FullApiInterface<T> extends GetConnect {
  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<List<T>?>>> findAll(QueryRequestDatatableEntity queryRequestEntity);

  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<T?>>> findOne(int id);

  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>> storeOne(dynamic t, {File? file});

  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<T>>> storeOneAndGetData(dynamic t, {File? file});

  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>> storeOneMultipleFiles(dynamic t,
      {List<File> files = const []});

  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>> updateOne(dynamic t, {File? file});

  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<T>>> updateOneAndGetData(dynamic t, {File? file});

  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>> updateOneMultipleFiles(dynamic t,
      {List<File> files = const []});

  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<T>>> updateOneMultipleFilesAndGetData(dynamic t,
      {List<File> files = const []});

  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>> storeOneStream(dynamic t, {File? file});

  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<T>>> storeOneStreamAndGetData(dynamic t, {File? file});

  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>> storeOneMultipleFilesStreamAnd(dynamic t,
      {List<File> files = const []});

  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<T?>>> storeOneMultipleFilesStreamAndGetData(dynamic t,
      {List<File> files = const []});

  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>> updateOneStream(dynamic t, {File? file});

  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<T>>> updateOneStreamAndGetData(dynamic t, {File? file});

  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>> updateOneMultipleFilesStreamAndGet(dynamic t,
      {List<File> files = const []});

  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<T>>> updateOneMultipleFilesStreamAndGetData(dynamic t,
      {List<File> files = const []});

  Future<Either<ResponseModel<InputErrorEntity>, ResponseModel<bool?>>> deleteOne(int id);


}
