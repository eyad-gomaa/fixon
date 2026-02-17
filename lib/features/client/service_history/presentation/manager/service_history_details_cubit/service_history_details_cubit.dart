import 'package:bloc/bloc.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/client/service_history/data/repo/service_details_repo.dart';
import 'package:fixon/features/client/service_history/presentation/manager/service_history_details_cubit/service_history_details_state.dart';
import 'package:meta/meta.dart';

class ServiceHistoryDetailsCubit extends Cubit<ServiceHistoryDetailsState> {
  ServiceHistoryDetailsCubit({required this.serviceDetailsRepo})
    : super(ServiceHistoryDetailsState());
  final ServiceDetailsRepo serviceDetailsRepo;
  Future<void> getServiceDetails(int id) async {
    emit(state.copyWith(status: CubitState.loading));
    final response = await serviceDetailsRepo.getServiceDetails(id);
    response.fold(
      (l) => emit(state.copyWith(status: CubitState.error, message: l)),
      (r) =>
          emit(state.copyWith(status: CubitState.success, serviceDetails: r)),
    );
  }
}
