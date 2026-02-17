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
}
