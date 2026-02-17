import 'package:bloc/bloc.dart';
import 'package:fixon/core/constants/keys.dart';
import 'package:fixon/core/local_storage_manager/secure_storage_helper.dart';
import 'package:fixon/core/local_storage_manager/shared_prefrences_helper.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/shared/auth/data/models/sign_in_model.dart';
import 'package:fixon/features/shared/change_password/data/settings_repo.dart';
import 'package:fixon/features/shared/change_password/presentation/manager/profile_cubit/profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit({required this.settingsRepo}) : super(ProfileState());
  final SettingsRepo settingsRepo;

  Future<void> updateUserData({required AuthUser user}) async {
    emit(state.copyWith(updateUserDataStatus: CubitState.loading));
    final response = await settingsRepo.updateUserData(user: user);
    response.fold(
      (l) => emit(
        state.copyWith(updateUserDataStatus: CubitState.error, message: l),
      ),
      (r) => emit(state.copyWith(updateUserDataStatus: CubitState.success)),
    );
  }

  Future<void> deleteAccount() async {
    emit(state.copyWith(deleteAccountStatus: CubitState.loading));
    final response = await settingsRepo.deleteAccount();
    response.fold(
      (l) => emit(
        state.copyWith(deleteAccountStatus: CubitState.error, message: l),
      ),
      (r) async {
        emit(state.copyWith(deleteAccountStatus: CubitState.success));
        getIt<SharedPrefsHelper>().remove(Keys.userData);
        getIt<SecureStorageHelper>().remove(Keys.token);
        getIt<SharedPrefsHelper>().remove(Keys.showOnboarding);
        getIt<SharedPrefsHelper>().remove(Keys.userType);
      },
    );
  }
}
