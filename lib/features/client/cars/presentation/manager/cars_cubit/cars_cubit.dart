import 'package:bloc/bloc.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/client/cars/data/models/add_car_model.dart';
import 'package:fixon/features/client/cars/data/repos/cars_repo.dart';
import 'package:fixon/features/client/cars/presentation/manager/cars_cubit/cars_state.dart';
import 'package:meta/meta.dart';

class CarsCubit extends Cubit<CarsState> {
  CarsCubit({required this.carsRepo}) : super(CarsState());
  final CarsRepo carsRepo;
  Future<void> getMyCars() async {
    emit(state.copyWith(getMyCarsState: CubitState.loading));
    final cars = await carsRepo.getMyCars();
    cars.fold(
      (l) => emit(state.copyWith(getMyCarsState: CubitState.error)),
      (r) => emit(state.copyWith(getMyCarsState: CubitState.success, cars: r)),
    );
  }
  Future<void> addCar(AddCarModel addCarModel) async {
    emit(state.copyWith(addCarState: CubitState.loading));
    final car = await carsRepo.addCar(addCarModel);
    car.fold(
      (l) => emit(state.copyWith(addCarState: CubitState.error, message: l)),
      (r) => emit(state.copyWith(addCarState: CubitState.success)),
    );
  }
  }
