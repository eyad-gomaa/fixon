import 'package:dartz/dartz.dart';
import 'package:fixon/core/networking/api_service.dart';
import 'package:fixon/features/technican/history/data/models/tech_history_model.dart';

class TechHistoryRepo {
  final ApiService apiService;
  TechHistoryRepo({required this.apiService});

  Future<Either<String, List<TechHistoryModel>>> getTechHistory({
    required String status,
  }) async {
    try {
      final response = await apiService.request(
        endPoint: '/mechanic/service-bookings',
        method: RequestMethod.get,
        queryParameters: {'type': status},
        transform: (json) {
          final body = json['data'];
          if (body is List) {
            return body
                .map(
                  (e) => TechHistoryModel.fromJson(e as Map<String, dynamic>),
                )
                .toList();
          }
          return <TechHistoryModel>[];
        },
      );
      return Right(response);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
