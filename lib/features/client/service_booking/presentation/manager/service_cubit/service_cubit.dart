import 'package:bloc/bloc.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/client/service_booking/data/repos/service_repo.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/service_cubit/service_state.dart';
import 'package:meta/meta.dart';

class ServiceCubit extends Cubit<ServiceState> {
  ServiceCubit({required this.serviceRepo}) : super(ServiceState());
  final ServiceRepo serviceRepo;
  Future<void> getServiceDetails(int id) async {
    emit(state.copyWith(getServiceDetailsStatus: CubitState.loading));
    final response = await serviceRepo.getServiceDetails(id);
    response.fold(
      (l) => emit(
        state.copyWith(getServiceDetailsStatus: CubitState.error, message: l),
      ),
      (r) => emit(
        state.copyWith(getServiceDetailsStatus: CubitState.success, service: r),
      ),
    );
  }

  void selectVariant(int variantId) {
    emit(state.copyWith(selectedVariantId: variantId));
  }
}
