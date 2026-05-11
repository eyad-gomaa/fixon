import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/client/service_booking/data/models/booking_details_model.dart';

class BookingDetailsState {
  final CubitState status;
  final BookingDetailsModel? bookingDetails;
  final String? message;

  BookingDetailsState({
    this.status = CubitState.initial,
    this.bookingDetails,
    this.message,
  });

  BookingDetailsState copyWith({
    CubitState? status,
    BookingDetailsModel? bookingDetails,
    String? message,
  }) {
    return BookingDetailsState(
      status: status ?? this.status,
      bookingDetails: bookingDetails ?? this.bookingDetails,
      message: message ?? this.message,
    );
  }
}
