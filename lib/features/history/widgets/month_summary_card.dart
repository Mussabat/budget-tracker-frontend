import 'package:flutter/material.dart';

class MonthSummaryCard extends StatelessWidget {
  final Map<String, dynamic> summary;

  const MonthSummaryCard({
    super.key,
    required this.summary,
  });

  Color _getColor(String category) {
    switch (category.toLowerCase()) {
      case 'food':
        return Colors.orange;
      case 'bills':
        return Colors.blue;
      case 'travel':
        return Colors.green;
      case 'toiletries':
        return Colors.purple;
      default:
        return Colors.teal;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isOverBudget = summary['is_over_budget'] as bool;
    final color = _getColor(summary['category']);
    final progress = summary['budget_limit'] > 0
        ? ((summary['total_spent'] as double) /
                (summary['budget_limit'] as double))
            .clamp(0.0, 1.0)
        : 0.0;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  summary['category'],
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isOverBudget
                        ? Colors.red.shade50
                        : Colors.green.shade50,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    isOverBudget ? 'Over Budget' : 'Within Budget',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: isOverBudget ? Colors.red : Colors.green,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStat('Budget',
                    '£${(summary['budget_limit'] as double).toStringAsFixed(2)}',
                    Colors.grey),
                _buildStat('Spent',
                    '£${(summary['total_spent'] as double).toStringAsFixed(2)}',
                    color,
                    center: true),
                _buildStat('Remaining',
                    '£${(summary['remaining'] as double).toStringAsFixed(2)}',
                    isOverBudget ? Colors.red : Colors.green,
                    align: CrossAxisAlignment.end),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: Colors.grey.shade200,
                valueColor: AlwaysStoppedAnimation<Color>(
                  isOverBudget ? Colors.red : color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(
    String label,
    String value,
    Color valueColor, {
    bool center = false,
    CrossAxisAlignment align = CrossAxisAlignment.start,
  }) {
    return Column(
      crossAxisAlignment: center ? CrossAxisAlignment.center : align,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: valueColor,
          ),
        ),
      ],
    );
  }
}