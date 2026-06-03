class CategoryModel {
  final int id;
  final String name;
  final double budgetLimit;

  CategoryModel({
    required this.id,
    required this.name,
    required this.budgetLimit,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
      budgetLimit: (json['budget_limit'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'budget_limit': budgetLimit};
  }
}
