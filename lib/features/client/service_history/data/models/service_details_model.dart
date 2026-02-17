class ServiceDetailsModel {
  final int id;
  final String serviceName;
  final String serviceDate;
  final String serviceIcon;
  final String image;
  final String? serviceVariantName;
  final int? mileage;
  final String? notes;
  final bool isRated;

  ServiceDetailsModel({
    required this.id,
    required this.serviceName,
    required this.serviceDate,
    required this.serviceIcon,
    required this.image,
    required this.serviceVariantName,
    this.mileage,
    this.notes,
    required this.isRated,
  });

  factory ServiceDetailsModel.fromJson(Map<String, dynamic> json) {
    return ServiceDetailsModel(
      id: json['id'] as int,
      serviceName: json['service_name'] as String,
      serviceDate: json['service_date'] as String,
      serviceIcon: json['service_icon'] as String,
      image: json['image'] as String,
      serviceVariantName: json['service_variant_name'] as String?,
      mileage: json['mileage'] != null ? (json['mileage'] as num?)?.toInt() : null,
      notes: json['notes'] as String?,
      isRated: json['is_rated'] as bool,
    );
  }
}