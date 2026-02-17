import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/technican/technican_service/data/models/service_condition_structure_model.dart';

class AddServiceConditionState {
  final CubitState? getStructureStatus;
  final List<ServiceConditionCategory>? structure;
  final String? errorMessage;
  final CubitState? submitStatus;

  AddServiceConditionState({
    this.getStructureStatus = CubitState.initial,
    this.structure,
    this.errorMessage,
    this.submitStatus = CubitState.initial,
  });

  AddServiceConditionState copyWith({
    CubitState? getStructureStatus,
    List<ServiceConditionCategory>? structure,
    String? errorMessage,
    CubitState? submitStatus,
  }) {
    return AddServiceConditionState(
      getStructureStatus: getStructureStatus ?? this.getStructureStatus,
      structure: structure ?? this.structure,
      errorMessage: errorMessage ?? this.errorMessage,
      submitStatus: submitStatus ?? this.submitStatus,
    );
  }
}
