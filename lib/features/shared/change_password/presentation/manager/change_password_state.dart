import 'package:fixon/core/utiles/cubit/base_state.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';

class ChangePasswordState extends BaseState {
  ChangePasswordState({super.status, super.message});
  ChangePasswordState copyWith({CubitState? status, String? message}) {
    return ChangePasswordState(
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }
}