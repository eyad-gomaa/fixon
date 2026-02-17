import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/shared/auth/data/repos/otp_repo.dart';
import 'package:fixon/features/shared/auth/presentation/manager/otp_cubit/otp_state.dart';

class OtpCubit extends Cubit<OtpState> {
  OtpCubit(this.otpRepo) : super(OtpState());
  final OtpRepo otpRepo;
  Future<void> sendOtp(String phone) async {
    final response = await otpRepo.sendOtp(phone);
    response.fold(
      (l) => emit(state.copyWith(status: CubitState.error, message: l)),
      (r) => null,
    );
  }

  Future<void> sendChangePhoneNumberOtp(String phone) async {
    final response = await otpRepo.sendChangePhoneNumberOtp(phone);
    response.fold(
      (l) => emit(state.copyWith(status: CubitState.error, message: l)),
      (r) => null,
    );
  }

  Future<void> verifyOtp(String otp, String phone) async {
    emit(state.copyWith(status: CubitState.loading));
    final response = await otpRepo.verifyOtp(otp, phone);
    response.fold(
      (l) => emit(state.copyWith(status: CubitState.error, message: l)),
      (r) => emit(state.copyWith(status: CubitState.success)),
    );
  }

  Future<void> vrifyChangePhoneNumber(String otp, String phone) async {
    emit(state.copyWith(status: CubitState.loading));
    final response = await otpRepo.verifyChangePhoneNumber(otp, phone);
    response.fold(
      (l) => emit(state.copyWith(status: CubitState.error, message: l)),
      (r) => emit(state.copyWith(status: CubitState.success)),
    );
  }

  Future<void> verifyForgetPasswordOtp(String otp, String phone) async {
    emit(state.copyWith(status: CubitState.loading));
    final response = await otpRepo.verifyForgetPasswordOtp(otp, phone);
    response.fold(
      (l) => emit(state.copyWith(status: CubitState.error, message: l)),
      (r) => emit(state.copyWith(status: CubitState.success)),
    );
  }
}
