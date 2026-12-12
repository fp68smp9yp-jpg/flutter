import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class MaisonKpiCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final bool isDark;

  const MaisonKpiCard({
    super.key,
    required this.title,
    required this.value,
    required this.subtitle,
    this.isDark = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkPrimary : AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isDark ? AppColors.darkPrimary : AppColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: isDark ? Colors.white70 : AppColors.mutedText,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value.isEmpty ? '—' : value,
            style: TextStyle(
              fontFamily: 'Georgia',
              fontSize: 26,
              color: isDark ? Colors.white : AppColors.darkText,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 11,
              color: isDark ? AppColors.accentGold : AppColors.mutedText,
            ),
          ),
        ],
      ),
    );
  }
}