import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class MaisonEmptyState extends StatelessWidget {
  final String message;

  const MaisonEmptyState({
    super.key,
    this.message = 'Нет данных. Ожидание подключения бэкенда.',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 13, color: AppColors.mutedText),
      ),
    );
  }
}