import 'package:flutter/material.dart';
import '../core/theme/maison_theme.dart';
import '../models/overview_models.dart';

class RhythmBarChartCard extends StatelessWidget {
  final String cardTitle;
  final String cardSubtitle;
  final String totalRevenueText;
  final String dateBadgeText;
  final String captionText;
  final List<ChartIntervalPoint> items;

  const RhythmBarChartCard({
    super.key,
    required this.cardTitle,
    required this.cardSubtitle,
    required this.totalRevenueText,
    required this.dateBadgeText,
    required this.captionText,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final maxVal = items.isEmpty
        ? 1.0
        : items
        .map((e) => e.value)
        .reduce((a, b) => a > b ? a : b)
        .clamp(1.0, double.infinity);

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
          Text(
            cardTitle,
            style: const TextStyle(
              fontSize: 22,
              fontFamily: 'Georgia',
              color: MaisonColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            cardSubtitle,
            style: const TextStyle(
              fontSize: 13,
              color: MaisonColors.textSecondary,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Выручка по времени',
                style: TextStyle(fontSize: 13, color: MaisonColors.textSecondary),
              ),
              Text(
                totalRevenueText,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: MaisonColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              if (dateBadgeText.isNotEmpty)
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: MaisonColors.infoBannerBg,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    dateBadgeText,
                    style: const TextStyle(
                      fontSize: 12,
                      color: MaisonColors.textPrimary,
                    ),
                  ),
                ),
              if (dateBadgeText.isNotEmpty) const SizedBox(width: 10),
              const Text(
                'Выручка в сомах',
                style: TextStyle(fontSize: 12, color: MaisonColors.textSecondary),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 165,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: items.map((pt) {
                final ratio = (pt.value / maxVal).clamp(0.08, 1.0);
                final barColor = pt.isHighlight
                    ? MaisonColors.goldAccent
                    : MaisonColors.oliveGreen;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          '${(pt.value / 1000).toStringAsFixed(0)} тыс.',
                          maxLines: 1,
                          style: const TextStyle(
                            fontSize: 10,
                            color: MaisonColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Flexible(
                          child: FractionallySizedBox(
                            heightFactor: ratio,
                            child: Container(
                              decoration: BoxDecoration(
                                color: barColor,
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(2),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          pt.label,
                          maxLines: 1,
                          style: const TextStyle(
                            fontSize: 11,
                            color: MaisonColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const Divider(height: 24, color: MaisonColors.borderLight),
          Text(
            captionText,
            style: const TextStyle(
              fontSize: 12,
              color: MaisonColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}