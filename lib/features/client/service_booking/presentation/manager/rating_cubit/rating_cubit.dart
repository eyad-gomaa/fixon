import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/client/service_booking/data/repos/booking_details_repo.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/rating_cubit/rating_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RatingCubit extends Cubit<RatingState> {
  RatingCubit({required this.bookingDetailsRepo}) : super(RatingState());

  final BookingDetailsRepo bookingDetailsRepo;

  void selectStars(int stars) {
    emit(state.copyWith(selectedStars: stars));
  }

  Future<void> submitRating({required int serviceBookingId}) async {
    if (state.selectedStars == 0) return;

    emit(state.copyWith(ratingStatus: CubitState.loading));
    final response = await bookingDetailsRepo.rateService(
      serviceBookingId: serviceBookingId,
      rating: state.selectedStars,
    );
    response.fold(
      (l) => emit(state.copyWith(ratingStatus: CubitState.error, message: l)),
      (r) => emit(state.copyWith(ratingStatus: CubitState.success)),
    );
  }
}
