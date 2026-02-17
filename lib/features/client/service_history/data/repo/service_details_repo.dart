import 'package:dartz/dartz.dart';
import 'package:fixon/core/networking/api_service.dart';
import 'package:fixon/features/client/service_booking/data/models/service_details_model.dart';
import 'package:fixon/features/client/service_history/data/models/service_details_model.dart';

class ServiceDetailsRepo {
  final ApiService apiService;
  ServiceDetailsRepo({required this.apiService});

  Future<Either<String, ServiceDetailsModel>> getServiceDetails(int id) async {
    try {
      final response = await apiService.request(
        endPoint: '/client/cars/history-service/$id',
        method: RequestMethod.get,
        transform: (json) =>
            ServiceDetailsModel.fromJson(json['body'] as Map<String, dynamic>),
      );
      return Right(response);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
