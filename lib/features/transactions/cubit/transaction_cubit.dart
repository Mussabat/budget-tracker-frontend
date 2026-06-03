import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/core/api/api_service.dart';
import 'package:frontend/features/transactions/cubit/transaction_state.dart';

class TransactionCubit extends Cubit<TransactionState> {
  final ApiService _apiService;

  TransactionCubit(this._apiService) : super(TransactionInitial());

  Future<void> createTransaction(
    double amount,
    DateTime date,
    int subcategoryId,
  ) async {
    emit(TransactionLoading());
    try {
      await _apiService.createTransaction(amount, date, subcategoryId);
      emit(TransactionSuccess());
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }

  Future<void> getMonthlySummary(int categoryId, String month) async {
    emit(TransactionLoading());
    try {
      final summary = await _apiService.getMonthlySummary(categoryId, month);
      emit(TransactionSummaryLoaded(summary));
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }

  Future<void> getTransactions(int subcategoryId) async {
    emit(TransactionLoading());
    try {
      final transactions = await _apiService.getTransactionsBySubcategory(subcategoryId);
      emit(TransactionListLoaded(transactions));
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }

  Future<void> updateTransaction(
    int transactionId,
    double amount,
    DateTime date,
    int subcategoryId,
  ) async {
    emit(TransactionLoading());
    try {
      await _apiService.updateTransaction(transactionId, amount, date);
      final transactions = await _apiService.getTransactionsBySubcategory(subcategoryId);
      emit(TransactionListLoaded(transactions));
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }

  Future<void> deleteTransaction(int transactionId, int subcategoryId) async {
    emit(TransactionLoading());
    try {
      await _apiService.deleteTransaction(transactionId);
      final transactions = await _apiService.getTransactionsBySubcategory(subcategoryId);
      emit(TransactionListLoaded(transactions));
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }
}
