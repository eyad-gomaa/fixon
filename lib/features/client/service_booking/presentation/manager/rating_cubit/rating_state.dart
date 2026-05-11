import 'package:fixon/core/utiles/cubit/cubit_states.dart';

class RatingState {
  final CubitState ratingStatus;
  final int selectedStars;
  final String? message;

  RatingState({
    this.ratingStatus = CubitState.initial,
    this.selectedStars = 0,
    this.message,
  });

  RatingState copyWith({
    CubitState? ratingStatus,
    int? selectedStars,
    String? message,
  }) {
    return RatingState(
      ratingStatus: ratingStatus ?? this.ratingStatus,
      selectedStars: selectedStars ?? this.selectedStars,
      message: message ?? this.message,
    );
  }
}
