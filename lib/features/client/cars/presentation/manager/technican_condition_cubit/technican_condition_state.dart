import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/client/cars/data/models/technican_condition_model.dart';

class TechnicanConditionState {
  final CubitState? getTechnicanConditionStatus;
  final List<TechnicanConditionCategoryModel> technicanCondition;
  final String? notes;
  final String? message;

  TechnicanConditionState({
    this.getTechnicanConditionStatus = CubitState.initial,
    this.technicanCondition = const [],
    this.notes,
    this.message,
  });
  TechnicanConditionState copyWith({
    CubitState? getTechnicanConditionStatus,
    List<TechnicanConditionCategoryModel>? technicanCondition,
    String? notes,
    String? message,
  }) {
    return TechnicanConditionState(
      getTechnicanConditionStatus:
          getTechnicanConditionStatus ?? this.getTechnicanConditionStatus,
      technicanCondition: technicanCondition ?? this.technicanCondition,
      notes: notes ?? this.notes,
      message: message ?? this.message,
    );
  }
}
