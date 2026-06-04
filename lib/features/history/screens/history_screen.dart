import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/core/theme/app_theme.dart';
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
      _selectedMonth =
          DateTime(_selectedMonth.year, _selectedMonth.month - 1);
    });
    _loadHistory();
  }

  void _nextMonth() {
    final now = DateTime.now();
    if (_selectedMonth.year == now.year &&
        _selectedMonth.month == now.month) {
      return;
    }
    setState(() {
      _selectedMonth =
          DateTime(_selectedMonth.year, _selectedMonth.month + 1);
    });
    _loadHistory();
  }

  @override
  Widget build(BuildContext context) {
    final monthLabel = DateFormat('MMMM yyyy').format(_selectedMonth);
    final now = DateTime.now();
    final isCurrentMonth = _selectedMonth.year == now.year &&
        _selectedMonth.month == now.month;

    return Scaffold(
      appBar: AppBar(title: const Text('Monthly History')),
      body: Column(
        children: [
          _MonthPicker(
            monthLabel: monthLabel,
            isCurrentMonth: isCurrentMonth,
            onPrevious: _previousMonth,
            onNext: _nextMonth,
          ),
          Expanded(
            child: BlocBuilder<HistoryCubit, HistoryState>(
              builder: (context, state) {
                if (state is HistoryLoading) {
                  return const Center(
                    child:
                        CircularProgressIndicator(color: AppTheme.primary),
                  );
                }
                if (state is HistoryError) {
                  return Center(
                      child: Text('Error: ${state.message}',
                          style: Theme.of(context).textTheme.bodyMedium));
                }
                if (state is HistoryLoaded) {
                  if (state.history.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: AppTheme.primary
                                  .withValues(alpha: 0.08),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.calendar_today_rounded,
                                size: 40, color: AppTheme.primary),
                          ),
                          const SizedBox(height: 16),
                          Text('No records for $monthLabel',
                              style:
                                  Theme.of(context).textTheme.titleMedium),
                          const SizedBox(height: 4),
                          Text('Try a different month',
                              style:
                                  Theme.of(context).textTheme.bodySmall),
                        ],
                      ),
                    );
                  }
                  return ListView(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    children: [
                      HistoryCard(
                          month: monthLabel, summaries: state.history),
                    ],
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _MonthPicker extends StatelessWidget {
  final String monthLabel;
  final bool isCurrentMonth;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  const _MonthPicker({
    required this.monthLabel,
    required this.isCurrentMonth,
    required this.onPrevious,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? const Color(0xFF334155) : AppTheme.border,
        ),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Row(
        children: [
          _NavBtn(icon: Icons.chevron_left_rounded, onPressed: onPrevious),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.calendar_month_rounded,
                    size: 16,
                    color: isDark
                        ? AppTheme.primaryDark
                        : AppTheme.primary),
                const SizedBox(width: 8),
                Text(monthLabel,
                    style: Theme.of(context).textTheme.titleSmall),
              ],
            ),
          ),
          _NavBtn(
            icon: Icons.chevron_right_rounded,
            onPressed: isCurrentMonth ? null : onNext,
          ),
        ],
      ),
    );
  }
}

class _NavBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;

  const _NavBtn({required this.icon, this.onPressed});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final enabled = onPressed != null;
    final color = isDark ? AppTheme.primaryDark : AppTheme.primary;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: const BorderRadius.all(Radius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Icon(
            icon,
            color: enabled ? color : AppTheme.muted,
            size: 22,
          ),
        ),
      ),
    );
  }
}
