import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/technican/history/data/models/tech_history_model.dart';

class TeckHomeState {
  final CubitState? getCurrentRequestsStatus;
  final List<TechHistoryModel>? currentRequests;
  final String? message;
  TeckHomeState({
    this.getCurrentRequestsStatus = CubitState.initial,
    this.currentRequests = const [],
    this.message,
  });
  TeckHomeState copyWith({
    CubitState? getCurrentRequestsStatus,
    List<TechHistoryModel>? currentRequests,
    String? message,
  }) {
    return TeckHomeState(
      getCurrentRequestsStatus: getCurrentRequestsStatus ?? this.getCurrentRequestsStatus,
      currentRequests: currentRequests ?? this.currentRequests,
      message: message ?? this.message,
    );
  }
}