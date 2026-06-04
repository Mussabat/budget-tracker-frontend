import 'package:flutter/material.dart';
import 'package:frontend/core/theme/app_theme.dart';
import 'package:frontend/features/history/widgets/month_summary_card.dart';

class HistoryCard extends StatelessWidget {
  final String month;
  final List<Map<String, dynamic>> summaries;

  const HistoryCard({super.key, required this.month, required this.summaries});

  bool get _allWithinBudget =>
      summaries.every((s) => !(s['is_over_budget'] as bool));

  @override
  Widget build(BuildContext context) {
    final isGood = _allWithinBudget;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isGood
                ? const Color(0xFF10B981).withValues(alpha: 0.08)
                : const Color(0xFFF97316).withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isGood
                  ? const Color(0xFF10B981).withValues(alpha: 0.3)
                  : const Color(0xFFF97316).withValues(alpha: 0.3),
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: isGood
                      ? const Color(0xFF10B981).withValues(alpha: 0.15)
                      : const Color(0xFFF97316).withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isGood
                      ? Icons.celebration_rounded
                      : Icons.warning_amber_rounded,
                  color: isGood
                      ? const Color(0xFF10B981)
                      : const Color(0xFFF97316),
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  isGood
                      ? 'Great job! You stayed within budget this month.'
                      : 'You exceeded your budget in some categories.',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: isGood
                        ? const Color(0xFF065F46)
                        : const Color(0xFF9A3412),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Categories',
          style: Theme.of(context)
              .textTheme
              .titleSmall
              ?.copyWith(color: AppTheme.muted),
        ),
        const SizedBox(height: 10),
        ...summaries.map((summary) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: MonthSummaryCard(summary: summary),
            )),
      ],
    );
  }
}
