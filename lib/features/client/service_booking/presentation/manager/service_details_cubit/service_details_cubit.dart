import 'package:fixon/features/client/service_booking/presentation/manager/service_details_cubit/service_details_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ServiceDetailsCubit extends Cubit<ServiceDetailsState> {
  ServiceDetailsCubit() : super(ServiceDetailsState());

  void selectDate(String date) {
    emit(state.copyWith(date: date));
  }

  void selectTime(String time) {
    emit(state.copyWith(time: time));
  }

  void selectLocation({
    required double lat,
    required double lng,
    required String locationName,
  }) {
    emit(state.copyWith(lat: lat, lng: lng, locationName: locationName));
  }
}
