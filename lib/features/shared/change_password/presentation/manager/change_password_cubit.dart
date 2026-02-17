import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/shared/change_password/data/settings_repo.dart';
import 'package:fixon/features/shared/change_password/presentation/manager/change_password_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  ChangePasswordCubit(this.settingsRepo) : super(ChangePasswordState());
  final SettingsRepo settingsRepo;
  Future<void> changePassword(
    String oldPassword,
    String newPassword,
    String confirmNewPassword,
  ) async {
    emit(state.copyWith(status: CubitState.loading));
    final response = await settingsRepo.changePassword(
      oldPassword,
      newPassword,
      confirmNewPassword,
    );
    response.fold(
      (l) => emit(state.copyWith(status: CubitState.error, message: l)),
      (r) => emit(state.copyWith(status: CubitState.success)),
    );
  }
}
