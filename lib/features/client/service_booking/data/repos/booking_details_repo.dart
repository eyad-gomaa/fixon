import 'package:dartz/dartz.dart';
import 'package:fixon/core/networking/api_service.dart';
import 'package:fixon/features/client/service_booking/data/models/booking_details_model.dart';

class BookingDetailsRepo {
  final ApiService apiService;

  BookingDetailsRepo({required this.apiService});

  Future<Either<String, BookingDetailsModel>> getBookingDetails(int id) async {
    try {
      final response = await apiService.request(
        endPoint: '/client/service-bookings/$id',
        method: RequestMethod.get,
        transform: (json) =>
            BookingDetailsModel.fromJson(json['data'] as Map<String, dynamic>),
      );
      return Right(response);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, void>> rateService({
    required int serviceBookingId,
    required int rating,
  }) async {
    try {
      await apiService.request(
        endPoint: '/client/service/rating',
        method: RequestMethod.post,
        data: {'service_booking_id': serviceBookingId, 'rating': rating},
      );
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
