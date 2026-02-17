import 'package:bloc/bloc.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/technican/technican_service/data/repo/tech_service_repo.dart';
import 'package:meta/meta.dart';

import 'package:fixon/features/technican/technican_service/presentation/manager/teck_service_cubit.dart/teck_service_state.dart';

class TeckServiceCubit extends Cubit<TeckServiceState> {
  TeckServiceCubit({required this.techServiceRepo}) : super(TeckServiceState());
  final TechServiceRepo techServiceRepo;
  Future<void> getServiceDetails(int id) async {
    emit(state.copyWith(getTechServiceStatus: CubitState.loading));
    final response = await techServiceRepo.getServiceDetails(id);
    response.fold(
      (l) => emit(
        state.copyWith(getTechServiceStatus: CubitState.error, message: l),
      ),
      (r) => emit(
        state.copyWith(
          getTechServiceStatus: CubitState.success,
          techService: r,
        ),
      ),
    );
  }
  Future<void> updateServiceStatus(int id, String status) async {
    emit(state.copyWith(updateServiceStatusStatus: CubitState.loading));
    final response = await techServiceRepo.updateServiceStatus(id, status);
    response.fold(
      (l) => emit(state.copyWith(updateServiceStatusStatus: CubitState.error, message: l)),
      (r) => emit(state.copyWith(updateServiceStatusStatus: CubitState.success)),
    );
  }
}
