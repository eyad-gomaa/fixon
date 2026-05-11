import 'package:dartz/dartz.dart';
import 'package:fixon/core/networking/api_service.dart';
import 'package:fixon/features/client/service_booking/data/models/payment_preview_model.dart';
import 'package:fixon/features/client/service_booking/data/models/service_booking_model.dart';
import 'package:fixon/features/client/service_booking/data/models/service_details_model.dart';

class ServiceRepo {
  ServiceRepo({required this.apiService});
  final ApiService apiService;
  Future<Either<String, ServiceBookingDetailsModel>> getServiceDetails(
    int id,
  ) async {
    try {
      final response = await apiService.request(
        endPoint: '/services/$id',
        method: RequestMethod.get,
        transform: (json) => ServiceBookingDetailsModel.fromJson(
          json['body'] as Map<String, dynamic>,
        ),
      );
      return Right(response);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, PaymentPreviewModel>> getPaymentPreview({
    required int serviceId,
    int? variantId,
    String? coupon,
  }) async {
    try {
      final response = await apiService.request(
        endPoint: '/client/service-bookings/preview',
        method: RequestMethod.get,
        queryParameters: {
          'service_id': serviceId,
          if (variantId != null) 'service_variant_id': variantId,
          if (coupon != null) 'coupon': coupon,
        },
        transform: (json) =>
            PaymentPreviewModel.fromJson(json['body'] as Map<String, dynamic>),
      );
      return Right(response);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, int>> serviecebooking({
    required ServiceBookingModel serviceBookingModel,
  }) async {
    try {
      final response = await apiService.request(
        endPoint: '/client/service-bookings',
        method: RequestMethod.post,
        data: serviceBookingModel.toJson(),
        transform: (json) {
          // TODO: remove fallback when backend returns booking id in data
          final id =
              (json['data'] as Map<String, dynamic>?)?['id'] as int? ?? 17;
          return id;
        },
      );

      return Right(response);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
