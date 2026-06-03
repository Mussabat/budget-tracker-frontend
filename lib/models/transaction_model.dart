class TransactionModel {
  final int id;
  final double amount;
  final DateTime date;
  final int subcategoryId;

  TransactionModel({
    required this.id,
    required this.amount,
    required this.date,
    required this.subcategoryId,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'],
      amount: (json['amount'] as num).toDouble(),
      date: DateTime.parse(json['date']),
      subcategoryId: json['subcategory_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'amount': amount,
      'date': date.toIso8601String(),
      'subcategory_id': subcategoryId,
    };
  }
}
