import 'package:fixon/features/client/cars/presentation/view/widgets/car_details_view_body.dart';
import 'package:fixon/features/client/service_history/data/models/history_model.dart';

class CarDetailsModel {
  final int? id;
  final String? image;
  final String? brand;
  final int? manufactureYear;
  final int? mileage;
  final bool needsMileageUpdate;
  final String? transmission;
  final String? engineCapacity;
  final dynamic lastServiceDate;
  final int? lastServiceMileage;
  final List<HistoryModel> previousServiceHistory;

  CarDetailsModel({
    this.id,
    this.image,
    this.brand,
    this.manufactureYear,
    this.mileage,
    this.needsMileageUpdate = false,
    this.transmission,
    this.engineCapacity,
    this.lastServiceDate,
    this.lastServiceMileage,
    this.previousServiceHistory = const [],
  });

  static int? _toInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is num) return value.toInt();
    return null;
  }

  factory CarDetailsModel.fromJson(Map<String, dynamic> json) {
    return CarDetailsModel(
      id: _toInt(json['id']),
      image: json['image'] as String?,
      brand: json['brand'] as String?,
      manufactureYear: _toInt(json['manufacture_year']),
      mileage: _toInt(json['mileage']),
      needsMileageUpdate: json['needs_mileage_update'] == true,
      transmission: json['transmission'] as String?,
      engineCapacity: json['engine_capacity']?.toString(),
      lastServiceDate: json['last_service_date'],
      lastServiceMileage: _toInt(json['last_service_mileage']),
      previousServiceHistory: json['previous_service_history'] != null
          ? List<HistoryModel>.from(
              json['previous_service_history'].map(
                (e) => HistoryModel.fromJson(e as Map<String, dynamic>),
              ),
            )
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image': image,
      'brand': brand,
      'manufacture_year': manufactureYear,
      'mileage': mileage,
      'needs_mileage_update': needsMileageUpdate,
      'transmission': transmission,
      'engine_capacity': engineCapacity,
      'last_service_date': lastServiceDate,
      'last_service_mileage': lastServiceMileage,
      'previous_service_history': previousServiceHistory,
    };
  }
}
