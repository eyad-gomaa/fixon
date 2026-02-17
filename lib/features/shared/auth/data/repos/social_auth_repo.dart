import 'package:dartz/dartz.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/networking/api_service.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/features/shared/auth/data/models/sign_in_model.dart';
import 'package:fixon/features/shared/auth/data/repos/apple_auth.dart';
import 'package:fixon/features/shared/auth/data/repos/google_auth.dart';
import 'package:fixon/core/utiles/app_logger.dart';

class SocialAuthRepo {
  final ApiService apiService;
  SocialAuthRepo({required this.apiService});
  AppleAuth appleAuth = AppleAuth();
  GoogleAuth googleAuth = GoogleAuth();

  Future socialAuth(String idToken) async {
    final response = await apiService.request(
      endPoint: '/auth/social',
      method: RequestMethod.post,
      data: {'id_token': idToken},
    );
    getIt<ApiService>().updateHeaders();
    return response;
  }

  Future<Either<String, SignInModel>> signInWithApple() async {
    try {
      final idToken = await appleAuth.signInWithApple();
      var response = await socialAuth(idToken);
      return Right(SignInModel.fromJson(response['body']));
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, SignInModel>> signInWithGoogle() async {
    try {
      final idToken = await googleAuth.signIn();
      AppLogger.log('idToken: $idToken');
      var response = await socialAuth(idToken);
      return Right(SignInModel.fromJson(response['body']));
    } catch (e) {
      AppLogger.logError('failed to sign in with google', e);
      return Left("failedToSignIn".tr());
    }
  }

  Future<Either<String, void>> addPhone(String phone, String token) async {
    try {
      await apiService.request(
        endPoint: '/complete-profile/phone',
        method: RequestMethod.post,
        data: {'phone': phone},
        headers: {'Authorization': 'Bearer $token'},
      );
      return Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
