import 'package:bloc/bloc.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/technican/technican_service/data/repo/tech_service_repo.dart';
import 'package:fixon/features/technican/technican_service/presentation/manager/cubit/add_service_condition_state.dart';

class AddServiceConditionCubit extends Cubit<AddServiceConditionState> {
  AddServiceConditionCubit(this._repo) : super(AddServiceConditionState());
  final TechServiceRepo _repo;

  Future<void> getCarConditionStructure() async {
    emit(state.copyWith(getStructureStatus: CubitState.loading));
    final result = await _repo.getCarConditionStructure();
    result.fold(
      (error) => emit(
        state.copyWith(
          getStructureStatus: CubitState.error,
          errorMessage: error,
        ),
      ),
      (structure) => emit(
        state.copyWith(
          getStructureStatus: CubitState.success,
          structure: structure,
        ),
      ),
    );
  }

  Future<void> submitCarCondition({
    required int serviceBookingId,
    required int mileage,
    required String notes,
    required List<int> optionIds,
  }) async {
    emit(state.copyWith(submitStatus: CubitState.loading));
    final result = await _repo.submitCarCondition(
      serviceBookingId: serviceBookingId,
      mileage: mileage,
      notes: notes,
      optionIds: optionIds,
    );
    result.fold(
      (error) => emit(
        state.copyWith(submitStatus: CubitState.error, errorMessage: error),
      ),
      (_) => emit(state.copyWith(submitStatus: CubitState.success)),
    );
  }
}
