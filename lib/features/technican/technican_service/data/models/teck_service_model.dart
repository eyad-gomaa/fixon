import 'package:fixon/features/client/home/data/models/car_model.dart';

class TechServiceModel {
  final int id;
  final String userName;
  final String serviceName;
  final String serviceImage;
  final String status;
  final String userPhone;
  final String address;
  final CarModel? car;
  final String? mechanicProgress;

  TechServiceModel({
    required this.id,
    required this.userName,
    required this.serviceName,
    required this.serviceImage,
    required this.status,
    required this.userPhone,
    required this.address,
    this.car,
    this.mechanicProgress,
  });

  factory TechServiceModel.fromJson(Map<String, dynamic> json) {
    return TechServiceModel(
      id: json['id'] as int,
      userName: json['user_name']?.toString() ?? '',
      serviceName: json['service_name']?.toString() ?? '',
      serviceImage: json['service_image']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
      userPhone: json['user_phone']?.toString() ?? '',
      address: json['address']?.toString() ?? '',
      car: json['car'] != null
          ? CarModel.fromJson(json['car'] as Map<String, dynamic>)
          : null,
      mechanicProgress: json['mechanic_progress']?.toString() ?? '',
    );
  }
}



