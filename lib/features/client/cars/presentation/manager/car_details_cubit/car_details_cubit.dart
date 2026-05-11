import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/client/cars/data/repos/car_details_repo.dart';
import 'package:fixon/features/client/cars/presentation/manager/car_details_cubit/car_details_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CarDetailsCubit extends Cubit<CarDetailsState> {
  CarDetailsCubit({required this.carDetailsRepo}) : super(CarDetailsState());
  final CarDetailsRepo carDetailsRepo;

  Future<void> getCarDetails(int id) async {
    emit(state.copyWith(status: CubitState.loading));
    final response = await carDetailsRepo.getCarDetails(id);
    response.fold(
      (l) => emit(state.copyWith(status: CubitState.error, message: l)),
      (r) => emit(state.copyWith(status: CubitState.success, car: r)),
    );
  }

  Future<void> updateMileage({required int carId, required int mileage}) async {
    emit(state.copyWith(updateMileageStatus: CubitState.loading));
    final response = await carDetailsRepo.updateMileage(
      carId: carId,
      mileage: mileage,
    );
    response.fold(
      (l) => emit(
        state.copyWith(updateMileageStatus: CubitState.error, message: l),
      ),
      (r) => emit(state.copyWith(updateMileageStatus: CubitState.success)),
    );
  }
}
