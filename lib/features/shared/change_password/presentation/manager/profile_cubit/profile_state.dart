import 'package:fixon/core/utiles/cubit/cubit_states.dart';

class ProfileState {
  final CubitState? updateUserDataStatus;
  final String? message;
  final CubitState? deleteAccountStatus;
  ProfileState({
    this.updateUserDataStatus,
    this.message,
    this.deleteAccountStatus,
  });
  ProfileState copyWith({
    CubitState? updateUserDataStatus,
    String? message,
    CubitState? deleteAccountStatus,
  }) {
    return ProfileState(
      updateUserDataStatus: updateUserDataStatus,
      message: message ?? this.message,
      deleteAccountStatus: deleteAccountStatus ?? this.deleteAccountStatus,
    );
  }
}
