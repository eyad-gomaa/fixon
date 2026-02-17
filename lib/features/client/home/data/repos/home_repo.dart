import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:fixon/core/constants/keys.dart';
import 'package:fixon/core/local_storage_manager/shared_prefrences_helper.dart';
import 'package:fixon/core/networking/api_service.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/utiles/app_logger.dart';
import 'package:fixon/features/client/home/data/models/banners.dart';
import 'package:fixon/features/client/home/data/models/car_model.dart';
import 'package:fixon/features/client/home/data/models/service_model.dart';
import 'package:fixon/features/shared/auth/data/models/sign_in_model.dart';

class HomeRepo {
  final ApiService apiService;
  HomeRepo({required this.apiService});
  Future<Either<String, AuthUser>> getUserData() async {
    try {
      final response = await apiService.request(
        endPoint: '/profile',
        method: RequestMethod.get,
      );
      AuthUser user = AuthUser.fromJson(response['body'][0]);
      getIt<SharedPrefsHelper>().setString(
        Keys.userData,
        jsonEncode(user.toJson()),
      );
      return Right(user);
    } catch (e) {
      AppLogger.logError(e.toString());
      return Left(e.toString());
    }
  }

  Future<Either<String, List<BannerModel>>> getBanners() async {
    try {
      var response = await apiService.request(
        endPoint: '/banners',
        method: RequestMethod.get,
        transform: (json) => (json['body'] as List)
            .map((e) => BannerModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
      return Right(response);
    } on Exception catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, List<ServiceModel>>> getServices() async {
    try {
      var response = await apiService.request(
        endPoint: '/services',
        method: RequestMethod.get,
        transform: (json) => (json['body']["services"] as List)
            .map((e) => ServiceModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
      return Right(response);
    } on Exception catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, List<CarModel>>> getMyCars() async {
    try {
      final response = await apiService.request(
        endPoint: '/client/cars',
        method: RequestMethod.get,
        transform: (json) => (json['body']['cars'] as List)
            .map((e) => CarModel.fromJson(e as Map<String, dynamic>))
            .toList()
            .take(2)
            .toList(),
      );
      return Right(response);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, bool>> needUpdateKilometerCounter() async {
    try {
      final response = await apiService.request(
        endPoint: '/client/needed-mileage-update',
        method: RequestMethod.get,
        transform: (json) => json['body']['userNeedsUpdate'],
      );
      return Right(response);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
