import 'package:bloc/bloc.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/shared/auth/data/repos/sign_up_repo.dart';
import 'package:fixon/features/shared/auth/presentation/manager/sign_up_cubit/sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit(this.signUpRepo) : super(SignUpState());
  final SignUpRepo signUpRepo;
  Future<void> signUp(
    String name,
    String email,
    String countryCode,
    String phone,
    String password,
    String confirmPassword,
  ) async {
    emit(state.copyWith(status: CubitState.loading));
    final response = await signUpRepo.signUp(
      name,
      email,
      countryCode,
      phone,
      password,
      confirmPassword,
    );
    response.fold(
      (l) => emit(state.copyWith(status: CubitState.error, message: l)),
      (r) => emit(state.copyWith(status: CubitState.success)),
    );
  }
}
