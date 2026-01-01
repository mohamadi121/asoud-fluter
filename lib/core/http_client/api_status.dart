import 'dart:developer';

import 'package:asood/locator.dart';
import 'package:dio/dio.dart';
import "package:dartz/dartz.dart";
import 'package:talker/talker.dart';

class Success {
  int? code;
  Either<Map<String, dynamic>?, List<dynamic>?>? response;
  String? message;

  Success({this.code, this.response, this.message});
}

class Failure {
  int? code;
  Object? errorResponse;

  Failure({this.code, this.errorResponse});
}

// Handles API responses using Dio
apiStatus(Response response) {
  final Talker talker = locator<Talker>();
  try {
    var res = response.data;

    if (res['success'] == true || res["results"] != null) {
      return Success(
        code: res['code'],
        response: res['data'] is List<dynamic> ? right(res["data"]) : left(res),
        message: res['message'],
      );
    } else {
      return Failure(
        code: res['code'],
        errorResponse: res['error']?['detail'] ?? 'خطای نامشخص!',
      );
    }
  } catch (e) {
    talker.info("------------------");
    talker.info(e.toString());
    return Failure(
      code: response.statusCode ?? 500,
      errorResponse: 'خطای پردازش پاسخ سرور $e',
    );
  }
}

// Handles API errors in case of network failure or other issues
Failure customApiStatus([Exception? e]) {
  if (e != null && e is DioException) {
    print(e.response!.data.toString());
    if ((e.response!.data as Map).containsKey("message")) {
      return Failure(code: 400, errorResponse: e.response!.data["message"]);
    }
    Map? resp = e.response?.data["error"]["details"];
    if (resp != null) {
      return Failure(code: 400, errorResponse: resp[resp.keys.first]);
    }
  }

  return Failure(code: 400, errorResponse: 'خطا ارتباط با سرور');
}

enum CWSStatus { initial, loading, success, failure }
