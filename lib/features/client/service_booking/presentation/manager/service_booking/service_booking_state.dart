import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/client/service_booking/data/models/payment_preview_model.dart';

class ServiceBookingState {
  final CubitState? getPaymentPreviewStatus;
  final CubitState? serviceBookingStatus;
  final PaymentPreviewModel? paymentPreview;
  final String? coupon;
  final String? message;
  final int? bookingId;

  ServiceBookingState({
    this.getPaymentPreviewStatus = CubitState.initial,
    this.serviceBookingStatus = CubitState.initial,
    this.paymentPreview,
    this.message,
    this.coupon,
    this.bookingId,
  });

  ServiceBookingState copyWith({
    CubitState? getPaymentPreviewStatus,
    CubitState? serviceBookingStatus,
    PaymentPreviewModel? paymentPreview,
    String? message,
    String? coupon,
    int? bookingId,
  }) {
    return ServiceBookingState(
      getPaymentPreviewStatus:
          getPaymentPreviewStatus ?? this.getPaymentPreviewStatus,
      serviceBookingStatus: serviceBookingStatus ?? this.serviceBookingStatus,
      paymentPreview: paymentPreview ?? this.paymentPreview,
      message: message ?? this.message,
      coupon: coupon ?? this.coupon,
      bookingId: bookingId ?? this.bookingId,
    );
  }
}
