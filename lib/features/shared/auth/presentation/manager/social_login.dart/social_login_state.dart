import 'package:fixon/core/utiles/cubit/base_state.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/shared/auth/data/models/sign_in_model.dart';

class SocialLoginState extends BaseState {
  SocialLoginState({
    super.status,
    super.message,
    this.signInModel,
    this.addPhoneStatus,
  });
  final SignInModel? signInModel;
  final CubitState? addPhoneStatus;
  SocialLoginState copyWith({
    CubitState? status,
    String? message,
    SignInModel? signInModel,
    CubitState? addPhoneStatus,
  }) {
    return SocialLoginState(
      status: status ?? this.status,
      message: message ?? this.message,
      signInModel: signInModel ?? this.signInModel,
      addPhoneStatus: addPhoneStatus ?? this.addPhoneStatus,
    );
  }
}
