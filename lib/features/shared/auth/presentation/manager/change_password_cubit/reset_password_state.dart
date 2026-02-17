import 'package:fixon/core/utiles/cubit/base_state.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';

class ResetPasswordState extends BaseState {
  ResetPasswordState({super.status, super.message});
  ResetPasswordState copyWith({CubitState? status, String? message}) {
    return ResetPasswordState(
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }
}