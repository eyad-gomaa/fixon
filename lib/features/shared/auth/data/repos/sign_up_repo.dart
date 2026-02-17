import 'package:dartz/dartz.dart';
import 'package:fixon/core/networking/api_service.dart';

class SignUpRepo {
  final ApiService apiService;
  SignUpRepo({required this.apiService});

  Future<Either<String, void>> signUp(
    String name,
    String email,
    String countryCode,
    String phone,
    String password,
    String confirmPassword,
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
      await apiService.request(
        endPoint: '/auth/register',
        method: RequestMethod.post,
        data: {
          'phone': formatedNumber(),
          'password': password,
          'password_confirmation': confirmPassword,
          'name': name,
          'email': email,
        },
      );
      return Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
