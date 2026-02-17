import 'package:dartz/dartz.dart';
import 'package:fixon/core/networking/api_service.dart';

class ResetPasswordRepo {
  final ApiService apiService;
  ResetPasswordRepo({required this.apiService});
  Future<Either<String, void>> resetPassword(
    String phone,
    String newPassword,
    String confirmNewPassword,
  ) async {
    try {
      await apiService.request(
        endPoint: 'password/reset',
        method: RequestMethod.post,
        data: {
          'phone': phone,
          'password': newPassword,
          'password_confirmation': confirmNewPassword,
        },
      );
      return Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
