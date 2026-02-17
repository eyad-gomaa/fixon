import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/client/service_history/data/models/history_model.dart';

class HistoryState {
  // get history
  CubitState? getHistoryStatus;
  List<HistoryModel>? history;
  HistoryState({
    this.getHistoryStatus = CubitState.initial,
    this.history = const [],
  });
  HistoryState copyWith({
    CubitState? getHistoryStatus,
    List<HistoryModel>? history,
  }) {
    return HistoryState(getHistoryStatus: getHistoryStatus ?? this.getHistoryStatus, history: history ?? this.history);
  }
}
