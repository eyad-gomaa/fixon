class ServiceBookingModel {
  int? serviceId;
  int? variantId;
  int? carId;
  String? data;
  String? time;
  String? lat;
  String? long;
  String? coupon;

  ServiceBookingModel({
    this.serviceId,
    this.variantId,
    this.carId,
    this.data,
    this.time,
    this.lat,
    this.long,
    this.coupon,
  });

  ServiceBookingModel copyWith({
    int? serviceId,
    int? variantId,
    int? carId,
    String? data,
    String? time,
    String? lat,
    String? long,
    String? coupon,
  }) {
    return ServiceBookingModel(
      serviceId: serviceId ?? this.serviceId,
      variantId: variantId ?? this.variantId,
      carId: carId ?? this.carId,
      data: data ?? this.data,
      time: time ?? this.time,
      lat: lat ?? this.lat,
      long: long ?? this.long,
      coupon: coupon ?? this.coupon,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'service_id': serviceId,
      'service_variant_id': variantId,
      'car_id': carId,
      'date': data,
      'time': _formatTimeForApi(time ?? ''),
      'latitude': lat,
      'longitude': long,
      if (coupon != null) 'coupon': coupon,
    };
  }

  String _formatTimeForApi(String time) {
    if (time.contains('AM') || time.contains('PM')) {
      return time;
    }
    final parts = time.split(':');
    if (parts.length != 2) return time;

    int hour = int.tryParse(parts[0]) ?? 0;
    final minute = parts[1].padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    if (hour == 0) {
      hour = 12;
    } else if (hour > 12) {
      hour = hour - 12;
    }

    final hourStr = hour.toString().padLeft(2, '0');
    return '$hourStr:$minute $period';
  }
}
