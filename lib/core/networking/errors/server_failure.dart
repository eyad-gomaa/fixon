import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/networking/errors/failure.dart';

class ServerFailure extends Failure {
  ServerFailure({required super.errMessage});

  // Server Failure From Dio Error
  factory ServerFailure.fromDioError({required DioException dioException}) {
    switch (dioException.type) {
      case DioExceptionType.connectionTimeout:
        return ServerFailure(errMessage: 'connectionTimeout'.tr());
      case DioExceptionType.sendTimeout:
        return ServerFailure(errMessage: 'sendTimeout'.tr());
      case DioExceptionType.receiveTimeout:
        return ServerFailure(errMessage: 'receiveTimeout'.tr());
      case DioExceptionType.badCertificate:
        return ServerFailure(errMessage: 'badCertificate'.tr());
      case DioExceptionType.badResponse:
        // Failure from response status code
        return ServerFailure.fromResponse(
          statusCode: dioException.response!.statusCode!,
          response: dioException.response!.data,
        );
      case DioExceptionType.cancel:
        return ServerFailure(errMessage: 'requestCancelled'.tr());
      case DioExceptionType.connectionError:
        return ServerFailure(errMessage: 'noInternetConnection'.tr());
      case DioExceptionType.unknown:
        return ServerFailure(errMessage: 'unknownError'.tr());
    }
  }

  factory ServerFailure.fromResponse({
    required int statusCode,
    required dynamic response,
  }) {
    if (statusCode == 404) {
      return ServerFailure(errMessage: response["message"]);
    } else if (statusCode == 500) {
      return ServerFailure(errMessage: 'serverProblem'.tr());
    } else if (statusCode == 400 ||
        statusCode == 401 ||
        statusCode == 403 ||
        statusCode == 422) {
      return ServerFailure(errMessage: response["message"]);
    } else {
      return ServerFailure(errMessage: 'unknownError'.tr());
    }
  }
}
