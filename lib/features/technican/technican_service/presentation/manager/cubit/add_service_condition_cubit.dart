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
      (structure) {
        final totalPages = (structure.length) + 1; // categories + last page
        emit(
          state.copyWith(
            getStructureStatus: CubitState.success,
            structure: structure,
            totalPages: totalPages,
          ),
        );
      },
    );
  }

  void selectOption(int itemId, int optionId) {
    final newMap = Map<int, int>.from(state.selectedOptionsByItemId);
    newMap[itemId] = optionId;
    emit(state.copyWith(selectedOptionsByItemId: newMap));
  }

  void updateMileage(String value) {
    emit(state.copyWith(mileage: value));
  }

  void updateNotes(String value) {
    emit(state.copyWith(notes: value));
  }

  void nextPage() {
    if (state.currentPage < state.totalPages - 1 && state.canGoNext) {
      emit(state.copyWith(currentPage: state.currentPage + 1));
    }
  }

  void previousPage() {
    if (state.currentPage > 0) {
      emit(state.copyWith(currentPage: state.currentPage - 1));
    }
  }

  Future<void> submitCarCondition({required int serviceBookingId}) async {
    if (!state.canGoNext) return;

    emit(state.copyWith(submitStatus: CubitState.loading));

    final mileage = int.tryParse(state.mileage.trim()) ?? 0;
    final notes = state.notes.trim();
    final optionIds = state.selectedOptionsByItemId.values.toList();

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
