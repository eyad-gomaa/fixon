class ServiceDetailsState {
  final String? date;
  final String? time;
  ServiceDetailsState({this.date, this.time});
  ServiceDetailsState copyWith({String? date, String? time}) {
    return ServiceDetailsState(
      date: date ?? this.date,
      time: time ?? this.time,
    );
  }
}
