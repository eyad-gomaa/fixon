import 'package:bloc/bloc.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/client/service_booking/data/models/service_booking_model.dart';
import 'package:fixon/features/client/service_booking/data/repos/service_repo.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/service_booking/service_booking_state.dart';

class ServiceBookingCubit extends Cubit<ServiceBookingState> {
  ServiceBookingCubit(this.serviceRepo) : super(ServiceBookingState());
  final ServiceRepo serviceRepo;
  Future<void> getPaymentPreview({
    required int serviceId,
    int? variantId,
    String? coupon,
  }) async {
    emit(state.copyWith(getPaymentPreviewStatus: CubitState.loading));
    final response = await serviceRepo.getPaymentPreview(
      serviceId: serviceId,
      variantId: variantId,
      coupon: coupon,
    );
    response.fold(
      (l) => emit(
        state.copyWith(getPaymentPreviewStatus: CubitState.error, message: l),
      ),
      (r) => emit(
        state.copyWith(
          getPaymentPreviewStatus: CubitState.success,
          paymentPreview: r,
        ),
      ),
    );
  }

  void setCoupon(String coupon) {
    emit(state.copyWith(coupon: coupon));
  }

  void serviceBooking({
    required ServiceBookingModel serviceBookingModel,
  }) async {
    emit(state.copyWith(serviceBookingStatus: CubitState.loading));

    try {
      final response = await serviceRepo.serviecebooking(
        serviceBookingModel: serviceBookingModel,
      );
      response.fold(
        (l) => emit(
          state.copyWith(serviceBookingStatus: CubitState.error, message: l),
        ),
        (r) => emit(
          state.copyWith(
            serviceBookingStatus: CubitState.success,
            bookingId: r,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          serviceBookingStatus: CubitState.error,
          message: e.toString(),
        ),
      );
    }
  }
}
