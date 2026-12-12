import 'package:flutter/material.dart';
import '../core/theme/maison_theme.dart';
import '../models/analytics_models.dart';

class ComparisonTableCard extends StatelessWidget {
  final String subtitle;
  final List<ComparisonRowItem> items;

  const ComparisonTableCard({
    super.key,
    required this.subtitle,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: MaisonColors.cardSurface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: MaisonColors.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Сравнение показателей',
            style: TextStyle(
              fontSize: 22,
              fontFamily: 'Georgia',
              color: MaisonColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 13,
              color: MaisonColors.textSecondary,
            ),
          ),
          const SizedBox(height: 16),
          ...items.map(
                (row) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  row.metricTitle,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: MaisonColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                _Line(label: row.previousLabel, value: row.previousValue),
                const SizedBox(height: 6),
                _Line(label: row.currentLabel, value: row.currentValue),
                const SizedBox(height: 6),
                _Line(
                  label: 'Изменение',
                  value: row.changeLabel,
                  boldValue: true,
                ),
                const Divider(height: 22, color: MaisonColors.borderLight),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Line extends StatelessWidget {
  final String label;
  final String value;
  final bool boldValue;

  const _Line({
    required this.label,
    required this.value,
    this.boldValue = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 14, color: MaisonColors.textSecondary),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: boldValue ? FontWeight.w600 : FontWeight.w500,
            color: MaisonColors.textPrimary,
          ),
        ),
      ],
    );
  }
}