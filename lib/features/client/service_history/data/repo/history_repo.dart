import 'package:dartz/dartz.dart';
import 'package:fixon/core/networking/api_service.dart';
import 'package:fixon/features/client/service_history/data/models/history_model.dart';

class HistoryRepo {
  final ApiService apiService;
  HistoryRepo({required this.apiService});

  Future<Either<String, List<HistoryModel>>> getHistory({
    String? status,
  }) async {
    try {
      final response = await apiService.request(
        endPoint: '/client/service-bookings/history?type=$status',
        method: RequestMethod.get,
        transform: (json) => (json['body'] as List)
            .map((e) => HistoryModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
      return Right(response);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
