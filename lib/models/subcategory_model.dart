class SubcategoryModel {
  final int id;
  final String name;
  final int categoryId;
  final double totalSpent;

  SubcategoryModel({
    required this.id,
    required this.name,
    required this.categoryId,
    this.totalSpent = 0.0,
  });

  factory SubcategoryModel.fromJson(Map<String, dynamic> json) {
    return SubcategoryModel(
      id: json['id'],
      name: json['name'],
      categoryId: json['category_id'],
      totalSpent: (json['total_spent'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'category_id': categoryId};
  }
}
