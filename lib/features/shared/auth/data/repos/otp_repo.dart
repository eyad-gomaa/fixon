import 'package:dartz/dartz.dart';
import 'package:fixon/core/networking/api_service.dart';

class OtpRepo {
  final ApiService apiService;
  OtpRepo({required this.apiService});

  Future<Either<String, void>> sendOtp(String phone) async {
    try {
      await apiService.request(
        endPoint: '/otp/send',
        method: RequestMethod.post,
        data: {'phone': phone},
      );
      return Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, void>> verifyOtp(String otp, String phone) async {
    try {
      await apiService.request(
        endPoint: '/otp/verify',
        method: RequestMethod.post,
        data: {'otp': otp, 'phone': phone},
      );
      return Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, void>> verifyChangePhoneNumber(String otp, String phone) async {
    try {
      await apiService.request(
        endPoint: '/profile/verify-phone',
        method: RequestMethod.post,
        data: {
          'otp': otp,
          'phone': phone,
        },
      );
      return Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, void>> sendChangePhoneNumberOtp(String phone) async {
    try {
      await apiService.request(
        endPoint: '/profile/change-phone',
        method: RequestMethod.post,
        data: {'phone': phone},
      );
      return Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, void>> verifyForgetPasswordOtp(
    String otp,
    String phone,
  ) async {
    try {
      await apiService.request(
        endPoint: '/otp/check',
        method: RequestMethod.post,
        data: {'otp': otp, 'phone': phone},
      );
      return Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
