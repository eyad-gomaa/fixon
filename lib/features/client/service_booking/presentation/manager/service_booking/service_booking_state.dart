import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/client/service_booking/data/models/payment_preview_model.dart';

class ServiceBookingState {
  final CubitState? getPaymentPreviewStatus;
  final PaymentPreviewModel? paymentPreview;
  final String? coupon;
  final String? message;
  ServiceBookingState({
    this.getPaymentPreviewStatus = CubitState.initial,
    this.paymentPreview,
    this.message,
    this.coupon,
  });
  ServiceBookingState copyWith({
    CubitState? getPaymentPreviewStatus,
    PaymentPreviewModel? paymentPreview,
    String? message,
    String? coupon,
  }) {
    return ServiceBookingState(
      getPaymentPreviewStatus:
          getPaymentPreviewStatus ?? this.getPaymentPreviewStatus,
      paymentPreview: paymentPreview ?? this.paymentPreview,
      message: message ?? this.message,
      coupon: coupon ?? this.coupon,
    );
  }
}
