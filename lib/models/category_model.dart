class CategoryModel {
  final int id;
  final String name;
  final double budgetLimit;
  final double totalSpent;

  CategoryModel({
    required this.id,
    required this.name,
    required this.budgetLimit,
    this.totalSpent = 0.0,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
      budgetLimit: (json['budget_limit'] as num).toDouble(),
      totalSpent: (json['total_spent'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'budget_limit': budgetLimit};
  }
}
