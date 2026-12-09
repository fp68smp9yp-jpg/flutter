import 'package:flutter/material.dart';
import '../core/theme/maison_theme.dart';

class KpiMetricCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final bool darkCard;

  const KpiMetricCard({
    super.key,
    required this.title,
    required this.value,
    required this.subtitle,
    this.darkCard = false,
  });

  @override
  Widget build(BuildContext context) {
    final bg = darkCard ? MaisonColors.darkSurface : MaisonColors.cardSurface;
    final titleColor =
    darkCard ? Colors.white70 : MaisonColors.textSecondary;
    final valueColor = darkCard ? Colors.white : MaisonColors.textPrimary;
    final subColor =
    darkCard ? MaisonColors.goldAccent : MaisonColors.textSecondary;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
        border: darkCard
            ? null
            : Border.all(color: MaisonColors.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(color: titleColor, fontSize: 12)),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontSize: 22,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          Text(subtitle, style: TextStyle(color: subColor, fontSize: 12)),
        ],
      ),
    );
  }
}