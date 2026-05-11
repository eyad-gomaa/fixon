import 'package:easy_localization/easy_localization.dart';

class ServiceDetailsState {
  final String date;
  final String time;
  final double? lat;
  final double? lng;
  final String? locationName;

  ServiceDetailsState({
    String? date,
    String? time,
    this.lat,
    this.lng,
    this.locationName,
  }) : date = date ?? DateFormat('yyyy-MM-dd').format(DateTime.now()),
       time =
           time ??
           '${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')}';

  ServiceDetailsState copyWith({
    String? date,
    String? time,
    double? lat,
    double? lng,
    String? locationName,
  }) {
    return ServiceDetailsState(
      date: date ?? this.date,
      time: time ?? this.time,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      locationName: locationName ?? this.locationName,
    );
  }
}
