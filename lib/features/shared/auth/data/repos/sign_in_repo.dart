import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:fixon/core/constants/keys.dart';
import 'package:fixon/core/local_storage_manager/secure_storage_helper.dart';
import 'package:fixon/core/networking/api_service.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/features/shared/auth/data/models/sign_in_model.dart';

class SignInRepo {
  final ApiService apiService;
  SignInRepo({required this.apiService});

  Future<Either<String, SignInModel>> signIn(
    String countryCode,
    String phone,
    String password,
  ) async {
    String formatedNumber() {
      if (countryCode == '+20') {
        if (phone.startsWith("0")) {
          return "$countryCode${phone.substring(1)}";
        }
      }
      return "$countryCode$phone";
    }

    try {
      var response = await apiService.request(
        endPoint: '/auth/login',
        method: RequestMethod.post,
        data: {'phone': formatedNumber(), 'password': password},
        transform: (json) => SignInModel.fromJson(json),
      );
      await getIt<SecureStorageHelper>().setString(Keys.token, response.token);
      await getIt<ApiService>().updateHeaders();
      return Right(response);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<void> signOut() async {
    await getIt<SecureStorageHelper>().remove(Keys.token);
  }
}
