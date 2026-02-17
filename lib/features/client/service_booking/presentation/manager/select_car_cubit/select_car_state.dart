import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/client/home/data/models/car_model.dart';

class SelectCarState {
  final int? selectedCarId;
  SelectCarState({this.selectedCarId});
  SelectCarState copyWith({int? selectedCarId}) {
    return SelectCarState(selectedCarId: selectedCarId ?? this.selectedCarId);
  }
}
