import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/technican/history/data/models/tech_history_model.dart';

class TeckHistoryState {
  final CubitState? getHistoryStatus;
  final List<TechHistoryModel> history;
  final String? message;

  TeckHistoryState({
    this.getHistoryStatus = CubitState.initial,
    this.history = const [],
    this.message,
  });

  TeckHistoryState copyWith({
    CubitState? getHistoryStatus,
    List<TechHistoryModel>? history = const [],
    String? message,
  }) {
    return TeckHistoryState(
      getHistoryStatus: getHistoryStatus ?? this.getHistoryStatus,
      history: history ?? this.history,
      message: message ?? this.message,
    );
  }
}
