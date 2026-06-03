import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/core/api/api_service.dart';
import 'package:frontend/features/subcategories/cubit/subcategory_state.dart';

class SubcategoryCubit extends Cubit<SubcategoryState> {
  final ApiService _apiService;

  SubcategoryCubit(this._apiService) : super(SubcategoryInitial());

  Future<void> getSubcategories(int categoryId) async {
    emit(SubcategoryLoading());
    try {
      final subcategories = await _apiService.getSubcategories(categoryId);
      emit(SubcategoryLoaded(subcategories));
    } catch (e) {
      emit(SubcategoryError(e.toString()));
    }
  }

  Future<void> createSubcategory(String name, int categoryId) async {
    try {
      await _apiService.createSubcategory(name, categoryId);
      await getSubcategories(categoryId);
    } catch (e) {
      emit(SubcategoryError(e.toString()));
    }
  }

  Future<void> updateSubcategory(int subcategoryId, String name, int categoryId) async {
    try {
      await _apiService.updateSubcategory(subcategoryId, name);
      emit(SubcategoryUpdated());
      await getSubcategories(categoryId);
    } catch (e) {
      emit(SubcategoryError(e.toString()));
    }
  }

  Future<void> deleteSubcategory(int subcategoryId, int categoryId) async {
    try {
      await _apiService.deleteSubcategory(subcategoryId);
      emit(SubcategoryDeleted());
      await getSubcategories(categoryId);
    } catch (e) {
      emit(SubcategoryError(e.toString()));
    }
  }
}