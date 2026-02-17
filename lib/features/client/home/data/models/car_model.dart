class CarModel {
  int id;
  String? image;
  String? brand;
  int? manufactureYear;
  int? mileage;
  bool? needsMileageUpdate;

  CarModel({
    required this.id,
    required this.image,
    required this.brand,
    required this.manufactureYear,
    required this.mileage,
    required this.needsMileageUpdate,
  });

  factory CarModel.fromJson(Map<String, dynamic> json) {
    return CarModel(
      id: json['id'],
      image: json['image'],
      brand: json['brand'],
      manufactureYear: json['manufacture_year'],
      mileage: json['mileage'],
      needsMileageUpdate: json['needs_mileage_update'],
    );
  }

  factory CarModel.dummy() {
    return CarModel(
      id: 1,
      image: 'https://via.placeholder.com/150',
      brand: 'Toyota',
      manufactureYear: null,
      mileage: null,
      needsMileageUpdate: null,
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
    };
  }
}
