import 'package:fixon/core/utiles/cubit/base_state.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/shared/auth/data/models/sign_in_model.dart';

class SignInState extends BaseState {
  final SignInModel? signInModel;
  SignInState({super.status, super.message, this.signInModel});

  SignInState copyWith({
    CubitState? status,
    String? message,
    SignInModel? signInModel,
  }) {
    return SignInState(
      status: status ?? this.status,
      message: message ?? this.message,
      signInModel: signInModel ?? this.signInModel,
    );
  }
}
