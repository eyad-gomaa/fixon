import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/client/service_booking/data/repos/booking_details_repo.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/booking_details_cubit/booking_details_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookingDetailsCubit extends Cubit<BookingDetailsState> {
  BookingDetailsCubit({required this.bookingDetailsRepo})
    : super(BookingDetailsState());

  final BookingDetailsRepo bookingDetailsRepo;

  Future<void> getBookingDetails(int id) async {
    emit(state.copyWith(status: CubitState.loading));
    final response = await bookingDetailsRepo.getBookingDetails(id);
    response.fold(
      (l) => emit(state.copyWith(status: CubitState.error, message: l)),
      (r) =>
          emit(state.copyWith(status: CubitState.success, bookingDetails: r)),
    );
  }
}
