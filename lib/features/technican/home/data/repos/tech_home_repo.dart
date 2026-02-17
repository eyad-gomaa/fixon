import 'package:dartz/dartz.dart';
import 'package:fixon/core/networking/api_service.dart';
import 'package:fixon/features/technican/history/data/models/tech_history_model.dart';

class TechHomeRepo {
  final ApiService apiService;
  TechHomeRepo({required this.apiService});

  Future<Either<String, List<TechHistoryModel>>> getCurrentRequests() async {
    try {
      final response = await apiService.request(
        endPoint: '/mechanic/service-bookings',
        method: RequestMethod.get,
        queryParameters: {'type': 'current'},
        transform: (json) => (json['data'] as List)
            .map((e) => TechHistoryModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
      return Right(response);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
