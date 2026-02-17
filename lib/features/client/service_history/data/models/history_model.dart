class HistoryModel {
  int id;
  String? name;
  String? image;
  String? date;
  HistoryModel({
    required this.id,
    required this.name,
    required this.image,
    required this.date,
  });

  factory HistoryModel.fromJson(Map<String, dynamic> json) {
    return HistoryModel(
      id: json['id'],
      name: json['service_name'],
      image: json['service_icon'],
      date: json['service_date'],
    );
  }

  factory HistoryModel.dummy() {
    return HistoryModel(
      id: 1,
      name: "battery_change",
      image: "https://via.placeholder.com/150",
      date: "date_example",
    );
  }
}
