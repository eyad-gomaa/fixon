import 'package:dartz/dartz.dart';
import 'package:fixon/core/networking/api_service.dart';
import 'package:fixon/features/client/cars/data/models/technican_condition_model.dart';
import 'package:fixon/features/client/service_history/data/models/history_model.dart';

class TechnicanConditionRepo {
  final ApiService apiService;
  TechnicanConditionRepo({required this.apiService});

  Future<Either<String, TechnicanConditionResponse>> getTechnicanCondition(
    int id,
  ) async {
    try {
      final response = await apiService.request(
        endPoint: '/client/car-condition/$id',
        method: RequestMethod.get,
        transform: (json) => TechnicanConditionResponse.fromJson(
          json['data'] as Map<String, dynamic>,
        ),
      );
      return Right(response);
    } catch (e) {
      return Left(e.toString());
    }
  }
}

class TechnicanConditionResponse {
  final String? notes;
  final List<TechnicanConditionCategoryModel> reports;

  TechnicanConditionResponse({required this.notes, required this.reports});

  factory TechnicanConditionResponse.fromJson(Map<String, dynamic> json) {
    final reportsJson = json['reports'];
    return TechnicanConditionResponse(
      notes: json['notes'] as String?,
      reports: reportsJson is List
          ? reportsJson
                .map(
                  (e) => TechnicanConditionCategoryModel.fromJson(
                    e as Map<String, dynamic>,
                  ),
                )
                .toList()
          : [],
    );
  }
}
