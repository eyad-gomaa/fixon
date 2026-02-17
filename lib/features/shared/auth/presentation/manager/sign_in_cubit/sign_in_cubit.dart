import 'package:bloc/bloc.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/shared/auth/data/repos/sign_in_repo.dart';
import 'package:fixon/features/shared/auth/presentation/manager/sign_in_cubit/sign_in_state.dart';

class SignInCubit extends Cubit<SignInState> {
  SignInCubit(this.signInRepo) : super(SignInState());
  final SignInRepo signInRepo;
  Future<void> signIn(String countryCode, String phone, String password) async {
    emit(state.copyWith(status: CubitState.loading));
    final response = await signInRepo.signIn(countryCode, phone, password);
    response.fold(
      (l) => emit(state.copyWith(status: CubitState.error, message: l)),
      (r) => emit(state.copyWith(status: CubitState.success, signInModel: r)),
    );
  }

  void signOut() async {
    await signInRepo.signOut();
    emit(state.copyWith(status: CubitState.success));
  }
}
