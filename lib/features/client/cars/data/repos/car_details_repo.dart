import 'package:dartz/dartz.dart';
import 'package:fixon/core/networking/api_service.dart';
import 'package:fixon/features/client/cars/data/models/car_details_model.dart';

class CarDetailsRepo {
  CarDetailsRepo({required this.apiService});
  final ApiService apiService;
  Future<Either<String, CarDetailsModel>> getCarDetails(int id) async {
    try {
      final response = await apiService.request(
        endPoint: '/client/cars/$id',
        method: RequestMethod.get,
        transform: (json) =>
            CarDetailsModel.fromJson(json['body'] as Map<String, dynamic>),
      );
      return Right(response);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, void>> updateMileage({
    required int carId,
    required int mileage,
  }) async {
    try {
      await apiService.request(
        endPoint: '/client/cars/$carId',
        method: RequestMethod.patch,
        data: {'mileage': mileage},
      );
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
