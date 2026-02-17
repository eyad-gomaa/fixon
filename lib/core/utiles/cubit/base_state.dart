import 'package:fixon/core/utiles/cubit/cubit_states.dart';

abstract class BaseState {
  final CubitState? status;
  final String? message;
  get isLoading => status == CubitState.loading;
  get isSuccess => status == CubitState.success;
  get isError => status == CubitState.error;
  BaseState({this.status = CubitState.initial, this.message});
}
