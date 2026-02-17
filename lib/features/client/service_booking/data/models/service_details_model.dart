import 'package:fixon/features/client/home/data/models/service_model.dart';

class ServiceBookingDetailsModel {
  final int? id;
  final String? name;
  final String? icon;
  final String? description;
  final num? price;
  final List<ServiceVariantModel> variants;
  final int? ratingCount;
  final Map<String, int>? ratingBreakdown;
  final num? averageRating;
  final List<ServiceModel> similarServices;

  ServiceBookingDetailsModel({
    this.id,
    this.name,
    this.icon,
    this.description,
    this.price,
    this.variants = const [],
    this.ratingCount,
    this.ratingBreakdown,
    this.averageRating,
    this.similarServices = const [],
  });

  static int? _toInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is num) return value.toInt();
    return null;
  }

  factory ServiceBookingDetailsModel.fromJson(Map<String, dynamic> json) {
    return ServiceBookingDetailsModel(
      id: _toInt(json['id']),
      name: json['name'] as String?,
      icon: json['icon'] as String?,
      description: json['description'] as String?,
      price: json['price'] as num?,
      variants: json['variants'] != null
          ? (json['variants'] as List)
                .map(
                  (e) =>
                      ServiceVariantModel.fromJson(e as Map<String, dynamic>),
                )
                .toList()
          : [],
      ratingCount: _toInt(json['rating_count']),
      ratingBreakdown: json['rating_breakdown'] != null
          ? (json['rating_breakdown'] as Map<String, dynamic>).map(
              (k, v) => MapEntry(k, (v is num) ? v.toInt() : 0),
            )
          : null,
      averageRating: json['average_rating'] as num?,
      similarServices: json['similar_services'] != null
          ? List<ServiceModel>.from(
              json['similar_services'].map(
                (e) => ServiceModel.fromJson(e as Map<String, dynamic>),
              ),
            )
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'description': description,
      'price': price,
      'variants': variants.map((e) => e.toJson()).toList(),
      'rating_count': ratingCount,
      'rating_breakdown': ratingBreakdown,
      'average_rating': averageRating,
      'similar_services': similarServices.map((e) => e.toJson()).toList(),
    };
  }
}

class ServiceVariantModel {
  final int? id;
  final String? name;
  final num? price;
  final bool isDefault;

  ServiceVariantModel({this.id, this.name, this.price, this.isDefault = false});

  static int? _toInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is num) return value.toInt();
    return null;
  }

  factory ServiceVariantModel.fromJson(Map<String, dynamic> json) {
    return ServiceVariantModel(
      id: _toInt(json['id']),
      name: json['name'] as String?,
      price: json['price'] as num?,
      isDefault: json['is_default'] == true,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'price': price, 'is_default': isDefault};
  }
}
