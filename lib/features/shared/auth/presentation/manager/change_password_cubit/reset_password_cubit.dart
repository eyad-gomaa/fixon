import 'package:flutter_bloc/flutter_bloc.dart';
  import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/shared/auth/data/repos/reset_password_repo.dart';
import 'package:fixon/features/shared/auth/presentation/manager/change_password_cubit/reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  ResetPasswordCubit(this.resetPasswordRepo) : super(ResetPasswordState());
  final ResetPasswordRepo resetPasswordRepo;
  Future<void> resetPassword(
    String phone,
    String newPassword,
    String confirmNewPassword,
  ) async {
    emit(state.copyWith(status: CubitState.loading));
    final response = await resetPasswordRepo.resetPassword(
      phone,
      newPassword,
      confirmNewPassword,
    );
    response.fold(
      (l) => emit(state.copyWith(status: CubitState.error, message: l)),
      (r) => emit(state.copyWith(status: CubitState.success)),
    );
  }
}
