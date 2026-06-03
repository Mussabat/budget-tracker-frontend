import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/core/api/api_service.dart';
import 'package:frontend/features/history/cubit/history_state.dart';

class HistoryCubit extends Cubit<HistoryState> {
  final ApiService _apiService;

  HistoryCubit(this._apiService) : super(HistoryInitial());

  Future<void> getMonthlyHistory(String month) async {
    emit(HistoryLoading());
    try {
      final history = await _apiService.getMonthlyHistory(month);
      emit(HistoryLoaded(history));
    } catch (e) {
      emit(HistoryError(e.toString()));
    }
  }
}