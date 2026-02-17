import 'package:bloc/bloc.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/technican/home/data/repos/tech_home_repo.dart';
import 'package:fixon/features/technican/home/presentation/manager/cubit/teck_home_state.dart';
import 'package:meta/meta.dart';

class TeckHomeCubit extends Cubit<TeckHomeState> {
  TeckHomeCubit({required this.techHomeRepo}) : super(TeckHomeState());
  final TechHomeRepo techHomeRepo;
  Future<void> getCurrentRequests() async {
    emit(state.copyWith(getCurrentRequestsStatus: CubitState.loading));
    final response = await techHomeRepo.getCurrentRequests();
    response.fold(
      (l) => emit(
        state.copyWith(getCurrentRequestsStatus: CubitState.error, message: l),
      ),
      (r) => emit(
        state.copyWith(
          getCurrentRequestsStatus: CubitState.success,
          currentRequests: r,
        ),
      ),
    );
  }
}
