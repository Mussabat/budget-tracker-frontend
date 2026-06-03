import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/features/history/cubit/history_cubit.dart';
import 'package:frontend/features/history/cubit/history_state.dart';
import 'package:frontend/features/history/widgets/history_card.dart';
import 'package:intl/intl.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  late DateTime _selectedMonth;

  @override
  void initState() {
    super.initState();
    _selectedMonth = DateTime.now();
    _loadHistory();
  }

  void _loadHistory() {
    final month = DateFormat('yyyy-MM').format(_selectedMonth);
    context.read<HistoryCubit>().getMonthlyHistory(month);
  }

  void _previousMonth() {
    setState(() {
      _selectedMonth = DateTime(
        _selectedMonth.year,
        _selectedMonth.month - 1,
      );
    });
    _loadHistory();
  }

  void _nextMonth() {
    if (_selectedMonth.month == DateTime.now().month &&
        _selectedMonth.year == DateTime.now().year) return;
    setState(() {
      _selectedMonth = DateTime(
        _selectedMonth.year,
        _selectedMonth.month + 1,
      );
    });
    _loadHistory();
  }

  @override
  Widget build(BuildContext context) {
    final monthLabel = DateFormat('MMMM yyyy').format(_selectedMonth);
    final isCurrentMonth = _selectedMonth.month == DateTime.now().month &&
        _selectedMonth.year == DateTime.now().year;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Monthly History'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.chevron_left),
                  onPressed: _previousMonth,
                ),
                Text(
                  monthLabel,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: Icon(
                    Icons.chevron_right,
                    color: isCurrentMonth ? Colors.grey.shade300 : null,
                  ),
                  onPressed: isCurrentMonth ? null : _nextMonth,
                ),
              ],
            ),
          ),
          Expanded(
            child: BlocBuilder<HistoryCubit, HistoryState>(
              builder: (context, state) {
                if (state is HistoryLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state is HistoryError) {
                  return Center(child: Text('Error: ${state.message}'));
                }
                if (state is HistoryLoaded) {
                  if (state.history.isEmpty) {
                    return const Center(
                      child: Text('No records found for this month.'),
                    );
                  }
                  return ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      HistoryCard(
                        month: monthLabel,
                        summaries: state.history,
                      ),
                    ],
                  );
                }
                return const SizedBox();
              },
            ),
          ),
        ],
      ),
    );
  }
}