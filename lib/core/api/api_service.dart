import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:frontend/models/category_model.dart';
import 'package:frontend/models/subcategory_model.dart';
import 'package:frontend/models/transaction_model.dart';

class ApiService {
  static const String baseUrl = 'http://127.0.0.1:8000';

  // ── Categories ──────────────────────────────────────────

  Future<List<CategoryModel>> getCategories() async {
    final response = await http.get(Uri.parse('$baseUrl/categories/'));
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => CategoryModel.fromJson(e)).toList();
    }
    throw Exception('Failed to load categories');
  }

  Future<CategoryModel> updateBudget(int categoryId, double budgetLimit) async {
    final response = await http.put(
      Uri.parse('$baseUrl/categories/$categoryId/budget'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'budget_limit': budgetLimit}),
    );
    if (response.statusCode == 200) {
      return CategoryModel.fromJson(jsonDecode(response.body));
    }
    throw Exception('Failed to update budget');
  }

  // ── Subcategories ────────────────────────────────────────

  Future<List<SubcategoryModel>> getSubcategories(int categoryId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/subcategories/$categoryId'),
    );
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => SubcategoryModel.fromJson(e)).toList();
    }
    throw Exception('Failed to load subcategories');
  }

  Future<SubcategoryModel> createSubcategory(
    String name,
    int categoryId,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/subcategories/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'name': name, 'category_id': categoryId}),
    );
    if (response.statusCode == 200) {
      return SubcategoryModel.fromJson(jsonDecode(response.body));
    }
    throw Exception('Failed to create subcategory');
  }

  Future<SubcategoryModel> updateSubcategory(
    int subcategoryId,
    String name,
  ) async {
    final response = await http.put(
      Uri.parse('$baseUrl/subcategories/$subcategoryId'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'name': name}),
    );
    if (response.statusCode == 200) {
      return SubcategoryModel.fromJson(jsonDecode(response.body));
    }
    throw Exception('Failed to update subcategory');
  }

  Future<void> deleteSubcategory(int subcategoryId) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/subcategories/$subcategoryId'),
    );
    if (response.statusCode != 200) {
      final data = jsonDecode(response.body);
      throw Exception(data['detail'] ?? 'Failed to delete subcategory');
    }
  }

  // ── Transactions ─────────────────────────────────────────

  Future<TransactionModel> createTransaction(
    double amount,
    DateTime date,
    int subcategoryId,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/transactions/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'amount': amount,
        'date': date.toIso8601String().split('T')[0],
        'subcategory_id': subcategoryId,
      }),
    );
    if (response.statusCode == 200) {
      return TransactionModel.fromJson(jsonDecode(response.body));
    }
    throw Exception('Failed to create transaction');
  }

  Future<List<TransactionModel>> getTransactionsBySubcategory(int subcategoryId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/transactions/subcategory/$subcategoryId'),
    );
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => TransactionModel.fromJson(e)).toList();
    }
    throw Exception('Failed to load transactions');
  }

  Future<TransactionModel> updateTransaction(
    int transactionId,
    double amount,
    DateTime date,
  ) async {
    final response = await http.put(
      Uri.parse('$baseUrl/transactions/$transactionId'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'amount': amount,
        'date': date.toIso8601String().split('T')[0],
      }),
    );
    if (response.statusCode == 200) {
      return TransactionModel.fromJson(jsonDecode(response.body));
    }
    throw Exception('Failed to update transaction');
  }

  Future<void> deleteTransaction(int transactionId) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/transactions/$transactionId'),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to delete transaction');
    }
  }

  Future<Map<String, dynamic>> getMonthlySummary(
    int categoryId,
    String month,
  ) async {
    final response = await http.get(
      Uri.parse('$baseUrl/transactions/summary/$categoryId?month=$month'),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    throw Exception('Failed to load summary');
  }

  Future<List<Map<String, dynamic>>> getMonthlyHistory(String month) async {
    final response = await http.get(
      Uri.parse('$baseUrl/transactions/history?month=$month'),
    );
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.cast<Map<String, dynamic>>();
    }
    throw Exception('Failed to load history');
  }
}
