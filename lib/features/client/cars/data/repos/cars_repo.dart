import 'dart:ffi';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/networking/api_service.dart';
import 'package:fixon/features/client/cars/data/models/add_car_model.dart';
import 'package:fixon/features/client/home/data/models/car_model.dart';

class CarsRepo {
  CarsRepo({required this.apiService});
  final ApiService apiService;
  Future<Either<String, List<CarModel>>> getMyCars() async {
    try {
      var response = await apiService.request(
        endPoint: "/client/cars",
        method: RequestMethod.get,
        transform: (json) => (json['body']['cars'] as List)
            .map((e) => CarModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
      return Right(response);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, Null>> addCar(AddCarModel addCarModel) async {
    try {
      await apiService.request(
        endPoint: "/client/cars",
        method: RequestMethod.post,
        data: await addCarModel.toFormData(),
      );
      return Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
