import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/client/service_history/data/repo/history_repo.dart';
import 'package:fixon/features/client/service_history/presentation/manager/service_history_cubit/history_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HistoryCubit extends Cubit<HistoryState> {
  HistoryCubit({required this.historyRepo}) : super(HistoryState()) {
    getHistory(status: "current");
  }
  final HistoryRepo historyRepo;

  Future<void> getHistory({String? status}) async {
    emit(state.copyWith(getHistoryStatus: CubitState.loading));
    final history = await historyRepo.getHistory(status: status);
    history.fold(
      (l) => emit(state.copyWith(getHistoryStatus: CubitState.error)),
      (r) => emit(
        state.copyWith(getHistoryStatus: CubitState.success, history: r),
      ),
    );
  }
}
