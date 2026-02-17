import 'package:dartz/dartz.dart';
import 'package:fixon/core/networking/api_service.dart';
import 'package:fixon/features/client/cars/data/models/technican_condition_model.dart';
import 'package:fixon/features/client/service_history/data/models/history_model.dart';

class TechnicanConditionRepo {
  final ApiService apiService;
  TechnicanConditionRepo({required this.apiService});

  Future<Either<String, List<TechnicanConditionCategoryModel>>> getTechnicanCondition(
    int id,
  ) async {
    try {
      final response = await apiService.request(
        endPoint: '/client/car-condition/$id',
        method: RequestMethod.get,
        transform: (json) => (json['data'] as List)
            .map((e) => TechnicanConditionCategoryModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
      return Right(response);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
