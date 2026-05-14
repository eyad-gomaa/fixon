import 'package:bloc/bloc.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/client/cars/data/repos/technican_condition_repo.dart';
import 'package:fixon/features/client/cars/presentation/manager/technican_condition_cubit/technican_condition_state.dart';

class TechnicanConditionCubit extends Cubit<TechnicanConditionState> {
  TechnicanConditionCubit({required this.technicanConditionRepo})
    : super(TechnicanConditionState());
  final TechnicanConditionRepo technicanConditionRepo;
  Future<void> getTechnicanCondition(int id) async {
    emit(state.copyWith(getTechnicanConditionStatus: CubitState.loading));
    final result = await technicanConditionRepo.getTechnicanCondition(id);
    result.fold(
      (l) => emit(
        state.copyWith(
          getTechnicanConditionStatus: CubitState.error,
          message: l,
        ),
      ),
      (r) => emit(
        state.copyWith(
          getTechnicanConditionStatus: CubitState.success,
          technicanCondition: r.reports,
          notes: r.notes,
        ),
      ),
    );
  }
}
