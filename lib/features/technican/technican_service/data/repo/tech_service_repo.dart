import 'package:dartz/dartz.dart';
import 'package:fixon/core/networking/api_service.dart';
import 'package:fixon/features/technican/technican_service/data/models/service_condition_structure_model.dart';
import 'package:fixon/features/technican/technican_service/data/models/teck_service_model.dart';

class TechServiceRepo {
  final ApiService apiService;
  TechServiceRepo({required this.apiService});

  Future<Either<String, List<ServiceConditionCategory>>>
  getCarConditionStructure() async {
    try {
      final response = await apiService.request<List<ServiceConditionCategory>>(
        endPoint: '/mechanic/car-condition-structure',
        method: RequestMethod.get,
        transform: (json) => (json['body'] as List)
            .map(
              (e) =>
                  ServiceConditionCategory.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      );
      return Right(response);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, TechServiceModel>> getServiceDetails(int id) async {
    try {
      final response = await apiService.request(
        endPoint: '/mechanic/service-bookings/$id',
        method: RequestMethod.get,
        transform: (json) =>
            TechServiceModel.fromJson(json['data'] as Map<String, dynamic>),
      );
      return Right(response);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, void>> updateServiceStatus(
    int id,
    String status,
  ) async {
    try {
      final response = await apiService.request(
        endPoint: '/mechanic/service-bookings/$id/update-status',
        method: RequestMethod.post,
        data: {'action': status},
      );
      return Right(response);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, void>> submitCarCondition({
    required int serviceBookingId,
    required int mileage,
    required String notes,
    required List<int> optionIds,
  }) async {
    try {
      final payload = {
        'service_booking_id': serviceBookingId,
        'mileage': mileage,
        'notes': notes,
        'conditions': optionIds.map((id) => {'option_id': id}).toList(),
      };

      await apiService.request(
        endPoint: '/mechanic/car-condition-structure',
        method: RequestMethod.post,
        data: payload,
      );
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
