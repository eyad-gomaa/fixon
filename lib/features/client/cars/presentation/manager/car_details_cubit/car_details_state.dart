import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/client/cars/data/models/car_details_model.dart';

class CarDetailsState {
  final CubitState? status;
  final CubitState? updateMileageStatus;
  final CarDetailsModel? car;
  final String? message;

  CarDetailsState({
    this.status = CubitState.initial,
    this.updateMileageStatus = CubitState.initial,
    this.car,
    this.message,
  });

  CarDetailsState copyWith({
    CubitState? status = CubitState.initial,
    CubitState? updateMileageStatus,
    CarDetailsModel? car,
    String? message,
  }) {
    return CarDetailsState(
      status: status ?? this.status,
      updateMileageStatus: updateMileageStatus ?? this.updateMileageStatus,
      car: car ?? this.car,
      message: message ?? this.message,
    );
  }
}
