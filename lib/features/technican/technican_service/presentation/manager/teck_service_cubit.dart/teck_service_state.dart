import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/technican/technican_service/data/models/teck_service_model.dart';

class TeckServiceState {
  final CubitState? getTechServiceStatus;
  final TechServiceModel? techService;
  final CubitState? updateServiceStatusStatus;
  final String? message;
  TeckServiceState({
    this.getTechServiceStatus = CubitState.initial,
    this.techService,
    this.updateServiceStatusStatus = CubitState.initial,
    this.message,
  });
  TeckServiceState copyWith({
    CubitState? getTechServiceStatus = CubitState.initial,
    CubitState? updateServiceStatusStatus = CubitState.initial,
    TechServiceModel? techService,
    String? message,
  }) {
    return TeckServiceState(
      getTechServiceStatus: getTechServiceStatus ?? this.getTechServiceStatus,
      techService: techService ?? this.techService,
      updateServiceStatusStatus:
          updateServiceStatusStatus ?? this.updateServiceStatusStatus,
      message: message ?? this.message,
    );
  }
}
