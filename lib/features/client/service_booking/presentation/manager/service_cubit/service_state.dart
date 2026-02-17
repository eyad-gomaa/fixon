import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/client/service_booking/data/models/service_details_model.dart';

class ServiceState {
  final CubitState? getServiceDetailsStatus;
  final ServiceBookingDetailsModel? service;
  final int? selectedVariantId;
  final String? message;
  ServiceState({
    this.getServiceDetailsStatus = CubitState.initial,
    this.service,
    this.selectedVariantId,
    this.message,
  });
  ServiceState copyWith({
    CubitState? getServiceDetailsStatus = CubitState.initial,
    ServiceBookingDetailsModel? service,
    int? selectedVariantId,
    String? message,
  }) {
    return ServiceState(
      getServiceDetailsStatus:
          getServiceDetailsStatus ?? this.getServiceDetailsStatus,
      service: service ?? this.service,
      selectedVariantId: selectedVariantId ?? this.selectedVariantId,
      message: message ?? this.message,
    );
  }
}
