import 'package:bloc/bloc.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/technican/history/data/tech_history_repo.dart';
import 'package:fixon/features/technican/history/presentation/manager/cubit/teck_history_state.dart';
import 'package:meta/meta.dart';

class TeckHistoryCubit extends Cubit<TeckHistoryState> {
  TeckHistoryCubit({required this.techHistoryRepo}) : super(TeckHistoryState());
  final TechHistoryRepo techHistoryRepo;
  Future<void> getTechHistory({required String status}) async {
    emit(state.copyWith(getHistoryStatus: CubitState.loading, history: []));
    final response = await techHistoryRepo.getTechHistory(status: status);
    response.fold(
      (l) =>
          emit(state.copyWith(getHistoryStatus: CubitState.error, message: l)),
      (r) => emit(
        state.copyWith(getHistoryStatus: CubitState.success, history: r),
      ),
    );
  }
}
