import 'package:bloc/bloc.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/shared/auth/data/repos/social_auth_repo.dart';
import 'package:fixon/features/shared/auth/presentation/manager/social_login.dart/social_login_state.dart';

class SocialLoginCubit extends Cubit<SocialLoginState> {
  SocialLoginCubit(this.socialAuthRepo) : super(SocialLoginState());
  final SocialAuthRepo socialAuthRepo;
  Future<void> signInWithApple() async {
    emit(state.copyWith(status: CubitState.loading));
    final response = await socialAuthRepo.signInWithApple();
    response.fold(
      (l) => emit(state.copyWith(status: CubitState.error, message: l)),
      (r) => emit(state.copyWith(status: CubitState.success, signInModel: r)),
    );
  }

  Future<void> signInWithGoogle() async {
    emit(state.copyWith(status: CubitState.loading));
    final response = await socialAuthRepo.signInWithGoogle();
    response.fold(
      (l) => emit(state.copyWith(status: CubitState.error, message: l)),
      (r) => emit(state.copyWith(status: CubitState.success, signInModel: r)),
    );
  }

  Future<void> addPhone(String phone, token) async {
    emit(state.copyWith(addPhoneStatus: CubitState.loading));
    final response = await socialAuthRepo.addPhone(phone, token ?? '');
    response.fold(
      (l) => emit(state.copyWith(addPhoneStatus: CubitState.error, message: l)),
      (r) => emit(state.copyWith(addPhoneStatus: CubitState.success)),
    );
  }
}
