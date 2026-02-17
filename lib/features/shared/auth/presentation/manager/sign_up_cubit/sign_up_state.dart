import 'package:fixon/core/utiles/cubit/base_state.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';

class SignUpState extends BaseState {
  SignUpState({super.status, super.message});
  SignUpState copyWith({
    CubitState? status,
    String? message,
  }) {
    return SignUpState(status: status ?? this.status, message: message ?? this.message);
  }
}
