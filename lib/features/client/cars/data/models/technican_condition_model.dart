class TechnicanConditionCategoryModel {
  int id;
  String name;
  String icon;
  List<TechnicanConditionItemModel>? items;

  TechnicanConditionCategoryModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.items,
  });

  factory TechnicanConditionCategoryModel.fromJson(Map<String, dynamic> json) {
    return TechnicanConditionCategoryModel(
      id: json['id'],
      name: json['name'],
      icon: json['icon'],
      items: (json['items'] as List)
          .map((e) => TechnicanConditionItemModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'items': items?.map((e) => e.toJson()).toList(),
    };
  }
}

class TechnicanConditionItemModel {
  int id;
  String name;
  SelectedOptionModel? selectedOption;

  TechnicanConditionItemModel({
    required this.id,
    required this.name,
    required this.selectedOption,
  });

  factory TechnicanConditionItemModel.fromJson(Map<String, dynamic> json) {
    return TechnicanConditionItemModel(
      id: json['id'],
      name: json['name'],
      selectedOption: SelectedOptionModel.fromJson(json['selected_option']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'selected_option': selectedOption?.toJson(),
    };
  }
}

class SelectedOptionModel {
  int id;
  String value;

  SelectedOptionModel({required this.id, required this.value});

  factory SelectedOptionModel.fromJson(Map<String, dynamic> json) {
    return SelectedOptionModel(id: json['id'], value: json['value']);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'value': value};
  }
}
