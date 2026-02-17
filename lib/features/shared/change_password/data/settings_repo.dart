import 'package:dartz/dartz.dart';
import 'package:fixon/core/networking/api_service.dart';
import 'package:fixon/features/shared/auth/data/models/sign_in_model.dart';

class SettingsRepo {
  final ApiService apiService;
  SettingsRepo({required this.apiService});

  Future<Either<String, void>> updateUserData({required AuthUser user}) async {
    try {
      await apiService.request(
        endPoint: '/profile',
        method: RequestMethod.post,
        data: await user.toFormData(),
        headers: {'Content-Type': 'multipart/form-data'},
      );
      return Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, void>> changePassword(
    String oldPassword,
    String newPassword,
    String confirmNewPassword,
  ) async {
    try {
      await apiService.request(
        endPoint: '/password/change',
        method: RequestMethod.post,
        data: {
          'current_password': oldPassword,
          'new_password': newPassword,
          'new_password_confirmation': confirmNewPassword,
        },
      );
      return Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, void>> changePhoneNumber(String phone) async {
    try {
      await apiService.request(
        endPoint: 'profile/change-phone',
        method: RequestMethod.post,
        data: {'phone': phone},
      );
      return Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, void>> deleteAccount() async {
    try {
      await apiService.request(
        endPoint: '/delete-account',
        method: RequestMethod.delete,
      );
      return Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }

  
}
