import 'package:flutter/material.dart';
import 'package:frontend/features/history/widgets/month_summary_card.dart';

class HistoryCard extends StatelessWidget {
  final String month;
  final List<Map<String, dynamic>> summaries;

  const HistoryCard({super.key, required this.month, required this.summaries});

  bool get _allWithinBudget =>
      summaries.every((s) => !(s['is_over_budget'] as bool));

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  month,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Icon(
                  _allWithinBudget ? Icons.celebration : Icons.warning_amber,
                  color: _allWithinBudget ? Colors.green : Colors.orange,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: _allWithinBudget
                    ? Colors.green.shade50
                    : Colors.orange.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                _allWithinBudget
                    ? '🎉 Great job! You stayed within budget this month!'
                    : '⚠️ You exceeded your budget in some categories.',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: _allWithinBudget
                      ? Colors.green.shade700
                      : Colors.orange.shade700,
                ),
              ),
            ),
            const SizedBox(height: 16),
            ...summaries.map((summary) => MonthSummaryCard(summary: summary)),
          ],
        ),
      ),
    );
  }
}
