import 'package:fixon/core/utiles/cubit/base_state.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/client/cars/data/models/car_details_model.dart';
import 'package:fixon/features/client/home/data/models/car_model.dart';

class CarDetailsState {
  final CubitState? status;
  final CarDetailsModel? car;
  final String? message;
  CarDetailsState({this.status = CubitState.initial, this.car, this.message});
  CarDetailsState copyWith({
    CubitState? status = CubitState.initial,
    CarDetailsModel? car,
    String? message,
  }) {
    return CarDetailsState(
      status: status ?? this.status,
      car: car ?? this.car,
      message: message ?? this.message,
    );
  }
}
