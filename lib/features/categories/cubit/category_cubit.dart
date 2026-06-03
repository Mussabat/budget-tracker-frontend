import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/core/api/api_service.dart';
import 'package:frontend/features/categories/cubit/category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  final ApiService _apiService;

  CategoryCubit(this._apiService) : super(CategoryInitial());

  Future<void> getCategories() async {
    emit(CategoryLoading());
    try {
      final categories = await _apiService.getCategories();
      emit(CategoryLoaded(categories));
    } catch (e) {
      emit(CategoryError(e.toString()));
    }
  }

  Future<void> updateBudget(int categoryId, double budgetLimit) async {
    try {
      final updated = await _apiService.updateBudget(categoryId, budgetLimit);
      emit(BudgetUpdated(updated));
      await getCategories();
    } catch (e) {
      emit(CategoryError(e.toString()));
    }
  }
}
