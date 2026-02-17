import 'package:easy_localization/easy_localization.dart';

class TechHistoryModel {
  final int id;
  final String userName;
  final String serviceName;
  final String serviceImage;
  final String status;

  TechHistoryModel({
    required this.id,
    required this.userName,
    required this.serviceName,
    required this.serviceImage,
    required this.status,
  });

  factory TechHistoryModel.fromJson(Map<String, dynamic> json) {
    return TechHistoryModel(
      id: json['id'] as int,
      userName: json['user_name']?.toString() ?? '',
      serviceName: json['service_name']?.toString() ?? '',
      serviceImage: json['service_image']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
    );
  }

  factory TechHistoryModel.dummy() {
    return TechHistoryModel(
      id: 1,
      userName: "eyad gomaa",
      serviceName: "Service Description",
      serviceImage: "https://via.placeholder.com/150",
      status: "inProgress".tr(),
    );
  }
}
