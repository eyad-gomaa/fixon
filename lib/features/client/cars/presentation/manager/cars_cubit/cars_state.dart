import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/client/home/data/models/car_model.dart';

class CarsState {
  final CubitState? getMyCarsState;
  final List<CarModel>? cars;
  final String? message;
  final CubitState? addCarState;
  CarsState({
    this.getMyCarsState = CubitState.initial,
    this.cars = const [],
    this.message,
    this.addCarState = CubitState.initial,
  });
  CarsState copyWith({
    CubitState? getMyCarsState,
    List<CarModel>? cars,
    String? message,
    CubitState? addCarState,
  }) {
    return CarsState(
      getMyCarsState: getMyCarsState ?? this.getMyCarsState,
      cars: cars ?? this.cars,
      message: message ?? this.message,
      addCarState: addCarState ?? this.addCarState,
    );
  }
}
