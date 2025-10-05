import 'package:get/get.dart';

abstract class DepositApiInterface<T> extends GetConnect {
  Future<Response<T>> transfer(int id);
  Future<Response<T>> history(int id);
}