import 'package:dio/dio.dart';

class AddCarModel {
  final String? image;
  final String? brand;
  final int? manufactureYear;
  final int? mileage;
  final String? transmission;
  final String? engineCapacity;

  AddCarModel({
    this.image,
    this.brand,
    this.manufactureYear,
    this.mileage,
    this.transmission,
    this.engineCapacity,
  });
  factory AddCarModel.fromJson(Map<String, dynamic> json) {
    return AddCarModel(
      image: json['image'],
      brand: json['brand'],
      manufactureYear: json['manufacture_year'],
      mileage: json['mileage'],
      transmission: json['transmission'],
      engineCapacity: json['engine_capacity'],
    );
  }
  Future<FormData> toFormData() async {
    final formData = FormData.fromMap({
      'image': await MultipartFile.fromFile(image!),
      'brand': brand,
      'manufacture_year': manufactureYear,
      'mileage': mileage,
      'transmission': transmission,
      'engine_capacity': engineCapacity,
    });
    return formData;
  }
}
