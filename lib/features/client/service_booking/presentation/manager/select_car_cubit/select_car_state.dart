class SelectCarState {
  final int? selectedCarId;
  SelectCarState({this.selectedCarId});
  SelectCarState copyWith({int? selectedCarId}) {
    return SelectCarState(selectedCarId: selectedCarId ?? this.selectedCarId);
  }
}
