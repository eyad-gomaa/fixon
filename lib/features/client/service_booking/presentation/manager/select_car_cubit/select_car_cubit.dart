import 'package:fixon/features/client/service_booking/presentation/manager/select_car_cubit/select_car_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SelectCarCubit extends Cubit<SelectCarState> {
  SelectCarCubit() : super(SelectCarState());
  void selectCar(int carId) {
    emit(state.copyWith(selectedCarId: carId));
  }
}
