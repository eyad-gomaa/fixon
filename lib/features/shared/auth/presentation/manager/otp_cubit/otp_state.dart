import 'package:fixon/core/utiles/cubit/base_state.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';

class OtpState extends BaseState {
  OtpState({super.status, super.message});
  OtpState copyWith({CubitState? status, String? message}) {
    return OtpState(
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }
}
