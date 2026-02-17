/// One category in the service condition structure (e.g. "المحرك والأنظمة الكهربائية").
class ServiceConditionCategory {
  final int id;
  final String name;
  final String icon;
  final List<ServiceConditionItem> items;

  ServiceConditionCategory({
    required this.id,
    required this.name,
    required this.icon,
    required this.items,
  });

  factory ServiceConditionCategory.fromJson(Map<String, dynamic> json) {
    return ServiceConditionCategory(
      id: json['id'] as int,
      name: json['name']?.toString() ?? '',
      icon: json['icon']?.toString() ?? '',
      items: (json['items'] as List<dynamic>?)
              ?.map((e) =>
                  ServiceConditionItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}

/// One checkable item under a category (e.g. "فلتر الزيت").
class ServiceConditionItem {
  final int id;
  final String name;
  final List<ServiceConditionOption> options;

  ServiceConditionItem({
    required this.id,
    required this.name,
    required this.options,
  });

  factory ServiceConditionItem.fromJson(Map<String, dynamic> json) {
    return ServiceConditionItem(
      id: json['id'] as int,
      name: json['name']?.toString() ?? '',
      options: (json['options'] as List<dynamic>?)
              ?.map((e) =>
                  ServiceConditionOption.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}

/// One selectable option for an item (e.g. "جيد", "يحتاج تغيير").
class ServiceConditionOption {
  final int id;
  final String value;

  ServiceConditionOption({
    required this.id,
    required this.value,
  });

  factory ServiceConditionOption.fromJson(Map<String, dynamic> json) {
    return ServiceConditionOption(
      id: json['id'] as int,
      value: json['value']?.toString() ?? '',
    );
  }
}
