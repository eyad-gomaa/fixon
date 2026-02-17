import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/client/service_history/data/models/service_details_model.dart';

class ServiceHistoryDetailsState {
  final CubitState? status;
  final ServiceDetailsModel? serviceDetails;
  final String? message;
  ServiceHistoryDetailsState({this.status = CubitState.initial, this.serviceDetails, this.message});
  ServiceHistoryDetailsState copyWith({
    CubitState? status = CubitState.initial,
    ServiceDetailsModel? serviceDetails,
    String? message,
  }) {
    return ServiceHistoryDetailsState(
      status: status ?? this.status,
      serviceDetails: serviceDetails ?? this.serviceDetails,
      message: message ?? this.message,
    );
  }
}